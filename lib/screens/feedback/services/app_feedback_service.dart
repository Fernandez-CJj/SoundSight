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

  Future<void> saveReview({required int rating, required String comment, required bool anonymous}) async {
    if (rating < 1 || rating > 5 || comment.trim().length > maximumCommentLength) {
      throw const FormatException('Invalid review.');
    }
    final uid = userId;
    final review = database.collection('appFeedback').doc(uid);
    final state = database.collection('users').doc(uid).collection('feedbackState').doc('main');
    final newPublicId = database.collection('publicAppFeedback').doc().id;
    await database.runTransaction<void>((transaction) async {
      final previous = await transaction.get<Map<String, dynamic>>(review);
      final profile = await transaction.get<Map<String, dynamic>>(database.collection('users').doc(uid));
      if (!profile.exists) throw StateError('User profile missing.');
      final data = profile.data()!;
      final originalProfile = previous.data()?['profileSnapshot'] as Map<String, dynamic>?;
      final originalSkillLevel = originalProfile?['skillLevel'];
      final snapshot = <String, dynamic>{
        'username': data['username'] as String? ?? '',
        'profileImageUrl': data['profileImageUrl'] as String? ?? '',
        // The testimonial describes the user's experience at first submission.
        'skillLevel': previous.exists ? originalSkillLevel : data['skillLevel'],
      };
      final publicId = previous.data()?['publicReviewId'] as String? ?? newPublicId;
      final createdAt = previous.data()?['createdAt'] ?? FieldValue.serverTimestamp();
      final updatedAt = FieldValue.serverTimestamp();
      transaction.set<Map<String, dynamic>>(review, <String, dynamic>{
        'rating': rating,
        'comment': comment.trim(),
        'anonymous': anonymous,
        'profileSnapshot': snapshot,
        'publicReviewId': publicId,
        'createdAt': createdAt,
        'updatedAt': updatedAt,
      });
      transaction.set<Map<String, dynamic>>(database.collection('publicAppFeedback').doc(publicId), <String, dynamic>{
        'displayName': anonymous ? 'Anonymous' : snapshot['username'],
        'profileImageUrl': anonymous ? '' : snapshot['profileImageUrl'],
        'skillLevel': snapshot['skillLevel'],
        'rating': rating,
        'comment': comment.trim(),
        'createdAt': createdAt,
        'updatedAt': updatedAt,
      });
      transaction.set<Map<String, dynamic>>(state, <String, dynamic>{'hasSubmittedReview': true}, SetOptions(merge: true));
    });
  }

  Future<void> deleteReview() async {
    final review = reviewReference;
    final state = stateReference;
    await database.runTransaction<void>((transaction) async {
      final previous = await transaction.get<Map<String, dynamic>>(review);
      if (!previous.exists) return;
      transaction.delete(database.collection('publicAppFeedback').doc(previous.data()!['publicReviewId'] as String));
      transaction.delete(review);
      // Removing a review must not restart automatic invitations.
      transaction.set<Map<String, dynamic>>(state, <String, dynamic>{'hasSubmittedReview': true}, SetOptions(merge: true));
    });
  }

  Future<void> recordActivity({bool lesson = false, bool performance = false}) async {
    final user = auth.currentUser;
    if (user == null) return;
    try {
      await database.collection('users').doc(user.uid).collection('feedbackState').doc('main').set({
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
    final results = await database.collection('users').doc(uid).collection('practice_results')
        .where('storageStatus', isEqualTo: 'complete').limit(1).get();
    final state = database.collection('users').doc(uid).collection('feedbackState').doc('main');
    await database.runTransaction<void>((transaction) async {
      final saved = await transaction.get<Map<String, dynamic>>(state);
      final data = saved.data() ?? <String, dynamic>{};
      transaction.set<Map<String, dynamic>>(state, <String, dynamic>{
        'hasCompletedLesson': data['hasCompletedLesson'] == true || ((profile.data()?['practiceLevel'] as num?) ?? 1) > 1,
        'hasFinishedPerformance': data['hasFinishedPerformance'] == true || results.docs.isNotEmpty,
      }, SetOptions(merge: true));
    });
  }

  Future<bool> claimInvitation() async {
    final state = stateReference;
    final review = reviewReference;
    return database.runTransaction<bool>((transaction) async {
      final current = await transaction.get<Map<String, dynamic>>(state);
      final submitted = await transaction.get<Map<String, dynamic>>(review);
      final data = FeedbackPromptState(current.data() ?? <String, dynamic>{});
      if (submitted.exists || !data.canPrompt(DateTime.now())) return false;
      transaction.set<Map<String, dynamic>>(state, <String, dynamic>{
        'promptCount': data.promptCount + 1,
        'lastPromptAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      return true;
    });
  }

  Future<void> stopInvitations() => stateReference.set({'neverAskAgain': true}, SetOptions(merge: true));
}
