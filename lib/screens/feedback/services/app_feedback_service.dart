import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:soundsight/screens/feedback/models/app_feedback.dart';

class AppFeedbackService {
  AppFeedbackService({FirebaseFirestore? firestore, FirebaseAuth? auth})
      : database = firestore ?? FirebaseFirestore.instance,
        auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore database;
  final FirebaseAuth auth;
  static const maximumCommentLength = 1000;

  String get userId => auth.currentUser!.uid;
  DocumentReference<Map<String, dynamic>> get reviewReference => database.collection('appFeedback').doc(userId);
  DocumentReference<Map<String, dynamic>> get stateReference => database.collection('users').doc(userId).collection('feedbackState').doc('main');

  bool _hasCompletedAssessment(Map<String, dynamic>? assessment, Map<String, dynamic>? profile) =>
      assessment?['status'] == 'completed' &&
      assessment?['completedAt'] is Timestamp &&
      const ['beginner', 'intermediate', 'advanced'].contains(assessment?['finalSkillLevel']) &&
      const ['beginner', 'intermediate', 'advanced'].contains(profile?['skillLevel']);

  Future<FeedbackPromptState> loadEligibility() async {
    final uid = userId;
    final profile = database.collection('users').doc(uid);
    final saved = await profile.collection('feedbackState').doc('main').get(const GetOptions(source: Source.server));
    final currentProfile = await profile.get(const GetOptions(source: Source.server));
    final assessment = await profile.collection('assessment').doc('current').get(const GetOptions(source: Source.server));
    final hasPerformance = await _hasSavedPerformance(uid);
    return _eligibility(saved.data(), currentProfile.data(), assessment.data(), hasPerformance);
  }

  FeedbackPromptState _eligibility(
    Map<String, dynamic>? saved,
    Map<String, dynamic>? profile,
    Map<String, dynamic>? assessment,
    bool hasPerformance,
  ) => FeedbackPromptState(<String, dynamic>{
    ...?saved,
    'hasCompletedAssessment': _hasCompletedAssessment(assessment, profile),
    'hasCompletedLesson': saved?['hasCompletedLesson'] == true || ((profile?['practiceLevel'] as num?) ?? 1) > 1,
    'hasFinishedPerformance': saved?['hasFinishedPerformance'] == true || hasPerformance,
  });

  Future<bool> _hasSavedPerformance(String uid) async {
    final results = await database.collection('users').doc(uid).collection('practice_results')
        .where('storageStatus', isEqualTo: 'complete').limit(1).get(const GetOptions(source: Source.server));
    return results.docs.isNotEmpty;
  }

  Stream<AppFeedback?> watchReview() => reviewReference.snapshots().map(
    (snapshot) => snapshot.exists ? AppFeedback.fromMap(snapshot.data()!) : null,
  );

  Stream<FeedbackPromptState> watchPromptState() => stateReference.snapshots().map(
    (snapshot) => FeedbackPromptState(snapshot.data() ?? <String, dynamic>{}),
  );

  Future<AppFeedback?> loadReview() async {
    final snapshot = await reviewReference.get(const GetOptions(source: Source.server));
    return snapshot.exists ? AppFeedback.fromMap(snapshot.data()!) : null;
  }

  Map<String, dynamic> _reviewData(Map<String, dynamic> review, Map<String, dynamic> profile, {bool preserveUpdatedAt = false}) {
    final anonymous = review['anonymous'] == true;
    final originalProfile = review['profileSnapshot'] as Map<String, dynamic>?;
    final skillLevel = review['schemaVersion'] == 2 ? review['skillLevel'] : originalProfile?['skillLevel'];
    return <String, dynamic>{
      'schemaVersion': 2,
      'anonymous': anonymous,
      'displayName': anonymous ? 'Anonymous' : profile['username'] as String? ?? '',
      'profileImageUrl': anonymous ? '' : profile['profileImageUrl'] as String? ?? '',
      // Keep the skill level from the original submission, including legacy reviews.
      'skillLevel': skillLevel,
      'rating': review['rating'],
      'comment': review['comment'],
      'createdAt': review['createdAt'],
      'updatedAt': preserveUpdatedAt ? review['updatedAt'] : FieldValue.serverTimestamp(),
    };
  }

  void _writeReviewProfile(
    Transaction transaction,
    DocumentReference<Map<String, dynamic>> review,
    Map<String, dynamic> data,
    Map<String, dynamic> profile,
  ) {
    transaction.set<Map<String, dynamic>>(review, _reviewData(data, profile, preserveUpdatedAt: true));
  }

  /// Keep the profile and public review identity consistent in the same commit.
  Future<void> updateProfileAndReview(Map<String, dynamic> updates) async {
    final profile = database.collection('users').doc(userId);
    final review = reviewReference;
    await database.runTransaction<void>((transaction) async {
      final currentProfile = await transaction.get<Map<String, dynamic>>(profile);
      final currentReview = await transaction.get<Map<String, dynamic>>(review);
      if (!currentProfile.exists) throw StateError('User profile missing.');
      final profileUpdates = <String, dynamic>{...updates, 'updatedAt': FieldValue.serverTimestamp()};
      transaction.update(profile, profileUpdates);
      if (currentReview.exists) {
        _writeReviewProfile(transaction, review, currentReview.data()!,
          <String, dynamic>{...currentProfile.data()!, ...profileUpdates});
      }
    });
  }

  /// Reconcile older reviews when their owner returns to the app.
  Future<void> syncReviewProfile() async {
    final review = reviewReference;
    final profile = database.collection('users').doc(userId);
    await database.runTransaction<void>((transaction) async {
      final currentReview = await transaction.get<Map<String, dynamic>>(review);
      if (!currentReview.exists) return;
      final currentProfile = await transaction.get<Map<String, dynamic>>(profile);
      if (!currentProfile.exists) return;
      final saved = currentReview.data()!;
      final latest = currentProfile.data()!;
      final anonymous = saved['anonymous'] == true;
      if (saved['schemaVersion'] == 2 &&
          saved['displayName'] == (anonymous ? 'Anonymous' : latest['username'] ?? '') &&
          saved['profileImageUrl'] == (anonymous ? '' : latest['profileImageUrl'] ?? '')) return;
      _writeReviewProfile(transaction, review, saved, latest);
    });
  }

  Future<void> saveReview({required int rating, required String comment, required bool anonymous}) async {
    if (rating < 1 || rating > 5 || comment.trim().length > maximumCommentLength) {
      throw const FormatException('Invalid review.');
    }
    final uid = userId;
    final review = database.collection('appFeedback').doc(uid);
    final state = database.collection('users').doc(uid).collection('feedbackState').doc('main');
    final hasPerformance = await _hasSavedPerformance(uid);
    await database.runTransaction<void>((transaction) async {
      final previous = await transaction.get<Map<String, dynamic>>(review);
      final profile = await transaction.get<Map<String, dynamic>>(database.collection('users').doc(uid));
      final assessment = await transaction.get<Map<String, dynamic>>(database.collection('users').doc(uid).collection('assessment').doc('current'));
      final progress = await transaction.get<Map<String, dynamic>>(state);
      if (!profile.exists) throw StateError('User profile missing.');
      final data = profile.data()!;
      if (!_eligibility(progress.data(), data, assessment.data(), hasPerformance).canSubmit) {
        throw StateError('Complete the assessment, one lesson level, and one performance before reviewing.');
      }
      final createdAt = previous.data()?['createdAt'] ?? FieldValue.serverTimestamp();
      final reviewData = _reviewData(<String, dynamic>{
        ...?previous.data(),
        if (!previous.exists) 'schemaVersion': 2,
        if (!previous.exists) 'skillLevel': data['skillLevel'],
        'rating': rating,
        'comment': comment.trim(),
        'anonymous': anonymous,
        'createdAt': createdAt,
      }, data);
      transaction.set<Map<String, dynamic>>(review, reviewData);
      // Restore eligibility if feedback metadata was removed from Firestore.
      transaction.set<Map<String, dynamic>>(state, <String, dynamic>{
        'hasCompletedAssessment': true,
        'hasCompletedLesson': true,
        'hasFinishedPerformance': true,
        'hasSubmittedReview': true,
      }, SetOptions(merge: true));
    });
  }

  Future<void> deleteReview() async {
    final review = reviewReference;
    final state = stateReference;
    await database.runTransaction<void>((transaction) async {
      final previous = await transaction.get<Map<String, dynamic>>(review);
      if (!previous.exists) return;
      transaction.delete(review);
      // Removing a review must not restart automatic invitations.
      transaction.set<Map<String, dynamic>>(state, <String, dynamic>{'hasSubmittedReview': true}, SetOptions(merge: true));
    });
  }

  Future<void> recordActivity({bool assessment = false, bool lesson = false, bool performance = false}) async {
    final user = auth.currentUser;
    if (user == null) return;
    try {
      await database.collection('users').doc(user.uid).collection('feedbackState').doc('main').set({
        if (assessment) 'hasCompletedAssessment': true,
        if (lesson) 'hasCompletedLesson': true,
        if (performance) 'hasFinishedPerformance': true,
        'lastCompletedActivityAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (error) {
      debugPrint('Could not record feedback eligibility: $error');
    }
  }

  Future<void> seedExistingProgress() async {
    final uid = userId;
    final profile = await database.collection('users').doc(uid).get();
    final assessment = await database.collection('users').doc(uid).collection('assessment').doc('current').get();
    final results = await database.collection('users').doc(uid).collection('practice_results')
        .where('storageStatus', isEqualTo: 'complete').limit(1).get();
    final state = database.collection('users').doc(uid).collection('feedbackState').doc('main');
    await database.runTransaction<void>((transaction) async {
      final saved = await transaction.get<Map<String, dynamic>>(state);
      final data = saved.data() ?? <String, dynamic>{};
      transaction.set<Map<String, dynamic>>(state, <String, dynamic>{
        'hasCompletedAssessment': data['hasCompletedAssessment'] == true || _hasCompletedAssessment(assessment.data(), profile.data()),
        'hasCompletedLesson': data['hasCompletedLesson'] == true || ((profile.data()?['practiceLevel'] as num?) ?? 1) > 1,
        'hasFinishedPerformance': data['hasFinishedPerformance'] == true || results.docs.isNotEmpty,
      }, SetOptions(merge: true));
    });
  }

  Future<bool> claimInvitation() async {
    final uid = userId;
    final profile = database.collection('users').doc(uid);
    final state = profile.collection('feedbackState').doc('main');
    final review = database.collection('appFeedback').doc(uid);
    final assessment = profile.collection('assessment').doc('current');
    final hasPerformance = await _hasSavedPerformance(uid);
    return database.runTransaction<bool>((transaction) async {
      final current = await transaction.get<Map<String, dynamic>>(state);
      final submitted = await transaction.get<Map<String, dynamic>>(review);
      final currentAssessment = await transaction.get<Map<String, dynamic>>(assessment);
      final currentProfile = await transaction.get<Map<String, dynamic>>(profile);
      final data = _eligibility(current.data(), currentProfile.data(), currentAssessment.data(), hasPerformance);
      if (submitted.exists || !data.canPrompt(DateTime.now())) return false;
      transaction.set<Map<String, dynamic>>(state, <String, dynamic>{
        'hasCompletedAssessment': true,
        'hasCompletedLesson': true,
        'hasFinishedPerformance': true,
        'promptCount': data.promptCount + 1,
        'lastPromptAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      return true;
    });
  }

  Future<void> stopInvitations() => stateReference.set({'neverAskAgain': true}, SetOptions(merge: true));
}
