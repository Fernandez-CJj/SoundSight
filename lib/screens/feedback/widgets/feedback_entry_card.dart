import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:soundsight/constants/constant.dart';
import 'package:soundsight/localization/localization_extension.dart';
import 'package:soundsight/screens/feedback/models/app_feedback.dart';
import 'package:soundsight/screens/feedback/screens/app_feedback_screen.dart';
import 'package:soundsight/screens/feedback/services/app_feedback_service.dart';
import 'package:soundsight/theme/app_theme_colors.dart';

class FeedbackEntryCard extends StatefulWidget {
  const FeedbackEntryCard({super.key, required this.colors});
  final AppThemeColors colors;

  @override
  State<FeedbackEntryCard> createState() => _FeedbackEntryCardState();
}

class _FeedbackEntryCardState extends State<FeedbackEntryCard> {
  late final Stream<AppFeedback?>? reviewStream = FirebaseAuth.instance.currentUser == null
      ? null : AppFeedbackService().watchReview();

  @override
  Widget build(BuildContext context) {
    final colors = widget.colors;
    if (reviewStream == null) return const SizedBox.shrink();
    return StreamBuilder<AppFeedback?>(
      stream: reviewStream,
      builder: (context, snapshot) {
        final hasReview = snapshot.data != null;
        return Material(
          color: colors.surfaceColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            side: BorderSide(color: colors.borderColor),
          ),
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
            leading: Icon(Icons.rate_review_outlined, color: colors.primaryColor),
            title: Text(hasReview ? context.l10n.feedbackYourReview : context.l10n.feedbackTitle,
              style: TextStyle(color: colors.primaryColor, fontWeight: FontWeight.w600)),
            subtitle: Text(hasReview ? context.l10n.feedbackManageDescription : context.l10n.feedbackEntryDescription,
              style: TextStyle(color: colors.secondaryTextColor)),
            trailing: Icon(Icons.chevron_right_rounded, color: colors.secondaryTextColor),
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
              builder: (_) => AppFeedbackScreen(colors: colors),
            )),
          ),
        );
      },
    );
  }
}
