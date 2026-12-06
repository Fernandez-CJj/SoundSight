import 'dart:async';

import 'package:flutter/material.dart';
import 'package:soundsight/constants/constant.dart';
import 'package:soundsight/localization/localization_extension.dart';
import 'package:soundsight/screens/feedback/services/app_feedback_service.dart';
import 'package:soundsight/screens/help_center/widgets/help_center_theme.dart';
import 'package:soundsight/theme/app_theme_colors.dart';
import 'package:soundsight/theme/app_colors.dart';
import 'package:soundsight/widgets/app_snack_bar.dart';
import 'package:soundsight/widgets/music_progress_dialog.dart';

class AppFeedbackScreen extends StatefulWidget {
  const AppFeedbackScreen({super.key, required this.colors});
  final AppThemeColors colors;

  @override
  State<AppFeedbackScreen> createState() => _AppFeedbackScreenState();
}

class _AppFeedbackScreenState extends State<AppFeedbackScreen> {
  final service = AppFeedbackService();
  final commentController = TextEditingController();
  int rating = 0;
  bool anonymous = false;
  bool hasReview = false;
  bool loading = true;
  bool loadFailed = false;
  bool eligible = false;
  bool busy = false;

  @override
  void initState() {
    super.initState();
    unawaited(loadReview());
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  Future<void> loadReview() async {
    setState(() { loading = true; loadFailed = false; });
    try {
      final review = await service.loadReview();
      final progress = await service.loadEligibility();
      if (!mounted) return;
      setState(() {
        hasReview = review != null;
        eligible = progress.canSubmit;
        rating = review?.rating ?? 0;
        anonymous = review?.anonymous ?? false;
        commentController.text = review?.comment ?? '';
        loading = false;
      });
    } catch (error, stackTrace) {
      debugPrint('Could not load review or feedback eligibility: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) setState(() { loading = false; loadFailed = true; });
    }
  }

  void showMessage(String message, {bool error = false}) {
    ScaffoldMessenger.of(context).showLatestSnackBar(appSnackBar(
      colors: widget.colors,
      message: message,
      type: error ? AppSnackBarType.error : AppSnackBarType.success,
    ));
  }

  Future<void> withProgress(String title, Future<void> Function() action) async {
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => MusicProgressDialog(
        colors: widget.colors,
        title: title,
        message: dialogContext.l10n.pleaseWait,
        icon: Icons.rate_review_outlined,
      ),
    );
    unawaited(navigator.push(route));
    try { await action(); }
    finally { if (route.isActive) navigator.removeRoute(route); }
  }

  Future<void> publishReview() async {
    if (busy || loading || loadFailed) return;
    if (!eligible) {
      showMessage(context.l10n.feedbackRequirements, error: true);
      return;
    }
    if (rating == 0) {
      showMessage(context.l10n.feedbackSelectRating, error: true);
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() => busy = true);
    try {
      await withProgress(context.l10n.feedbackPublishing, () => service.saveReview(
        rating: rating, comment: commentController.text, anonymous: anonymous,
      ));
      if (!mounted) return;
      setState(() => hasReview = true);
      showMessage(context.l10n.feedbackPublished);
    } catch (_) {
      if (mounted) showMessage(context.l10n.feedbackSaveFailed, error: true);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> deleteReview() async {
    if (busy) return;
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: widget.colors.surfaceColor,
        surfaceTintColor: widget.colors.surfaceColor,
        title: Text(context.l10n.feedbackDeleteTitle, style: TextStyle(color: widget.colors.primaryColor)),
        content: Text(context.l10n.feedbackDeleteDescription, style: TextStyle(color: widget.colors.secondaryTextColor)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(context.l10n.cancel)),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(foregroundColor: widget.colors.destructiveColor),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );
    if (!mounted || shouldDelete != true) return;
    setState(() => busy = true);
    try {
      await withProgress(context.l10n.deletingProgress, service.deleteReview);
      if (!mounted) return;
      setState(() { hasReview = false; rating = 0; anonymous = false; commentController.clear(); });
      showMessage(context.l10n.feedbackDeleted);
    } catch (_) {
      if (mounted) showMessage(context.l10n.feedbackDeleteFailed, error: true);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = widget.colors;
    final l10n = context.l10n;
    return Theme(
      data: helpCenterTheme(context, colors),
      child: PopScope(
        canPop: !busy,
        child: Scaffold(
          backgroundColor: colors.backgroundColor,
          appBar: AppBar(
            backgroundColor: colors.backgroundColor,
            foregroundColor: colors.primaryColor,
            surfaceTintColor: Colors.transparent,
            centerTitle: true,
            title: Text(hasReview ? l10n.feedbackYourReview : l10n.feedbackTitle,
              style: const TextStyle(fontSize: AppTextSizes.sectionTitle, fontWeight: FontWeight.w600)),
          ),
          body: loading
              ? Center(child: CircularProgressIndicator(color: colors.primaryColor))
              : loadFailed
              ? Center(child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Text(l10n.feedbackLoadFailed, textAlign: TextAlign.center),
                    const SizedBox(height: AppSpacing.sm),
                    OutlinedButton(onPressed: loadReview, child: Text(l10n.feedbackRetry)),
                  ]),
                ))
              : SafeArea(
                  top: false,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 600),
                      child: ListView(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        children: [
                          Text(l10n.feedbackIntroduction, style: TextStyle(color: colors.secondaryTextColor, height: 1.5)),
                          if (!eligible) ...[
                            const SizedBox(height: AppSpacing.md),
                            Container(
                              padding: const EdgeInsets.all(AppSpacing.md),
                              decoration: BoxDecoration(
                                color: colors.surfaceColor,
                                borderRadius: BorderRadius.circular(AppRadius.md),
                                border: Border.all(color: colors.borderColor),
                              ),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Icon(Icons.info_outline_rounded, color: colors.primaryColor),
                                const SizedBox(height: AppSpacing.sm),
                                Text(l10n.feedbackRequirements, style: TextStyle(color: colors.secondaryTextColor, height: 1.5)),
                                const SizedBox(height: AppSpacing.sm),
                                OutlinedButton(onPressed: busy ? null : loadReview, child: Text(l10n.feedbackRetry)),
                              ]),
                            ),
                          ],
                          const SizedBox(height: AppSpacing.lg),
                          Text(l10n.feedbackRatingLabel, style: TextStyle(color: colors.primaryColor, fontWeight: FontWeight.w600)),
                          const SizedBox(height: AppSpacing.sm),
                          Row(children: List.generate(5, (index) => Expanded(
                            child: Semantics(
                              label: l10n.feedbackRatingOption(index + 1),
                              selected: rating == index + 1,
                              child: IconButton(
                                tooltip: l10n.feedbackRatingOption(index + 1),
                                onPressed: busy || !eligible ? null : () => setState(() => rating = index + 1),
                                icon: Icon(index < rating ? Icons.star_rounded : Icons.star_outline_rounded),
                                color: index < rating
                                    ? (colors.isDarkMode ? AppColors.darkRatingStar : AppColors.lightRatingStar)
                                    : colors.secondaryTextColor,
                                iconSize: 32,
                              ),
                            ),
                          ))),
                          Text(
                            rating == 0 ? l10n.feedbackSelectRating : l10n.feedbackRatingOption(rating),
                            textAlign: TextAlign.center,
                            style: TextStyle(color: colors.secondaryTextColor, fontSize: AppTextSizes.label),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          TextField(
                            controller: commentController,
                            enabled: !busy && eligible,
                            minLines: 4,
                            maxLines: 8,
                            maxLength: AppFeedbackService.maximumCommentLength,
                            style: TextStyle(color: colors.primaryColor, fontSize: AppTextSizes.body, height: 1.5),
                            cursorColor: colors.primaryColor,
                            textCapitalization: TextCapitalization.sentences,
                            onTapOutside: (_) => FocusScope.of(context).unfocus(),
                            decoration: InputDecoration(
                              labelText: l10n.feedbackCommentLabel,
                              hintText: l10n.feedbackCommentHint,
                              floatingLabelBehavior: FloatingLabelBehavior.always,
                              alignLabelWithHint: true,
                              labelStyle: TextStyle(color: colors.secondaryTextColor, fontSize: AppTextSizes.label),
                              floatingLabelStyle: TextStyle(color: colors.primaryColor, fontSize: AppTextSizes.label, fontWeight: FontWeight.w600),
                              hintStyle: TextStyle(color: colors.secondaryTextColor, fontSize: AppTextSizes.label),
                              counterStyle: TextStyle(color: colors.secondaryTextColor, fontSize: AppTextSizes.caption),
                              filled: true,
                              fillColor: colors.surfaceColor,
                              contentPadding: const EdgeInsets.all(AppSpacing.md),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppRadius.md),
                                borderSide: BorderSide(color: colors.borderColor),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppRadius.md),
                                borderSide: BorderSide(color: colors.secondaryTextColor.withValues(alpha: 0.5)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppRadius.md),
                                borderSide: BorderSide(color: colors.primaryColor, width: 1.5),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppRadius.md),
                                borderSide: BorderSide(color: colors.borderColor),
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          SwitchListTile.adaptive(
                            contentPadding: EdgeInsets.zero,
                            value: anonymous,
                            onChanged: busy || !eligible ? null : (value) => setState(() => anonymous = value),
                            title: Text(l10n.feedbackAnonymous),
                            subtitle: Text(l10n.feedbackAnonymousDescription),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Container(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            decoration: BoxDecoration(
                              color: colors.surfaceColor,
                              borderRadius: BorderRadius.circular(AppRadius.md),
                              border: Border.all(color: colors.borderColor),
                            ),
                            child: Text(l10n.feedbackPublicNotice, style: TextStyle(color: colors.secondaryTextColor, fontSize: AppTextSizes.label, height: 1.5)),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          FilledButton(
                            onPressed: busy || !eligible ? null : publishReview,
                            style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
                            child: Text(hasReview ? l10n.feedbackUpdate : l10n.feedbackPublish, textAlign: TextAlign.center),
                          ),
                          if (hasReview) ...[
                            const SizedBox(height: AppSpacing.sm),
                            TextButton(
                              onPressed: busy ? null : deleteReview,
                              style: TextButton.styleFrom(foregroundColor: colors.destructiveColor),
                              child: Text(l10n.feedbackDeleteTitle),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
