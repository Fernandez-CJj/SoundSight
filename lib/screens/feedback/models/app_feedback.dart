import 'package:cloud_firestore/cloud_firestore.dart';

class AppFeedback {
  const AppFeedback({required this.rating, required this.comment, required this.anonymous});

  final int rating;
  final String comment;
  final bool anonymous;

  factory AppFeedback.fromMap(Map<String, dynamic> data) => AppFeedback(
    rating: (data['rating'] as num).toInt(),
    comment: data['comment'] as String? ?? '',
    anonymous: data['anonymous'] == true,
  );
}

class FeedbackPromptState {
  FeedbackPromptState(Map<String, dynamic> data)
      : hasCompletedAssessment = data['hasCompletedAssessment'] == true,
        hasCompletedLesson = data['hasCompletedLesson'] == true,
        hasFinishedPerformance = data['hasFinishedPerformance'] == true,
        hasSubmittedReview = data['hasSubmittedReview'] == true,
        neverAskAgain = data['neverAskAgain'] == true,
        promptCount = (data['promptCount'] as num?)?.toInt() ?? 0,
        lastPromptAt = (data['lastPromptAt'] as Timestamp?)?.toDate(),
        lastCompletedActivityAt = (data['lastCompletedActivityAt'] as Timestamp?)?.toDate();

  final bool hasCompletedAssessment;
  final bool hasCompletedLesson;
  final bool hasFinishedPerformance;
  final bool hasSubmittedReview;
  final bool neverAskAgain;
  final int promptCount;
  final DateTime? lastPromptAt;
  final DateTime? lastCompletedActivityAt;

  bool get canSubmit => hasCompletedAssessment && hasCompletedLesson && hasFinishedPerformance;

  bool canPrompt(DateTime now) {
    if (!canSubmit ||
        hasSubmittedReview || neverAskAgain || promptCount >= 2) return false;
    if (promptCount == 0) return true;
    return lastPromptAt != null && lastCompletedActivityAt != null &&
        now.difference(lastPromptAt!) >= const Duration(days: 7) &&
        lastCompletedActivityAt!.isAfter(lastPromptAt!);
  }
}
