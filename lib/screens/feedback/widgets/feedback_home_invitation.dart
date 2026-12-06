import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:soundsight/constants/constant.dart';
import 'package:soundsight/localization/localization_extension.dart';
import 'package:soundsight/screens/feedback/models/app_feedback.dart';
import 'package:soundsight/screens/feedback/screens/app_feedback_screen.dart';
import 'package:soundsight/screens/feedback/services/app_feedback_service.dart';
import 'package:soundsight/theme/app_theme_colors.dart';

enum _InvitationAction { review, later, never }

/// Refreshes completed activities when Home becomes visible, then checks locally.
class FeedbackHomeInvitation extends StatefulWidget {
  const FeedbackHomeInvitation({super.key, required this.colors, required this.canPresent});
  final AppThemeColors colors;
  final bool Function() canPresent;

  @override
  State<FeedbackHomeInvitation> createState() => _FeedbackHomeInvitationState();
}

class _FeedbackHomeInvitationState extends State<FeedbackHomeInvitation> with WidgetsBindingObserver {
  final service = AppFeedbackService();
  StreamSubscription<FeedbackPromptState>? subscription;
  StreamSubscription<AppFeedback?>? reviewSubscription;
  Timer? timer;
  FeedbackPromptState? state;
  bool foreground = true;
  bool reviewLoaded = false;
  bool hasReview = false;
  bool checking = false;
  bool claimed = false;
  bool refreshing = false;
  bool needsRefresh = true;
  bool routeWasCurrent = false;
  DateTime nextRefresh = DateTime.fromMillisecondsSinceEpoch(0);
  DateTime nextCheck = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    foreground = WidgetsBinding.instance.lifecycleState == null ||
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
    if (FirebaseAuth.instance.currentUser == null) return;
    subscription = service.watchPromptState().listen((value) { state = value; }, onError: (Object error) {
      state = null;
      debugPrint('Feedback invitation unavailable: $error');
    });
    reviewSubscription = service.watchReview().listen((value) {
      reviewLoaded = true;
      hasReview = value != null;
    }, onError: (Object _) { reviewLoaded = false; });
    timer = Timer.periodic(const Duration(seconds: 3), (_) => unawaited(checkInvitation()));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isCurrent = ModalRoute.of(context)?.isCurrent == true;
    if (isCurrent && !routeWasCurrent) {
      needsRefresh = true;
      nextRefresh = DateTime.fromMillisecondsSinceEpoch(0);
    }
    routeWasCurrent = isCurrent;
  }

  Future<void> refreshProgress() async {
    if (refreshing || !mounted) return;
    refreshing = true;
    needsRefresh = false;
    try {
      final review = await service.loadReview();
      final progress = await service.loadEligibility();
      if (!mounted) return;
      hasReview = review != null;
      reviewLoaded = true;
      state = progress;
      if (hasReview) {
        try { await service.syncReviewProfile(); }
        catch (error) { debugPrint('Could not sync feedback profile: $error'); }
      }
    } catch (error) {
      state = null;
      needsRefresh = true;
      nextRefresh = DateTime.now().add(const Duration(seconds: 30));
      debugPrint('Could not load feedback eligibility: $error');
    } finally {
      refreshing = false;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState value) {
    foreground = value == AppLifecycleState.resumed;
    if (foreground) {
      needsRefresh = true;
      nextRefresh = DateTime.fromMillisecondsSinceEpoch(0);
    }
  }

  bool get safeToPresent => mounted && foreground && reviewLoaded && !hasReview &&
      ModalRoute.of(context)?.isCurrent == true && widget.canPresent() &&
      MediaQuery.viewInsetsOf(context).bottom == 0;

  Future<void> checkInvitation() async {
    if (checking || refreshing || !mounted || !foreground ||
        ModalRoute.of(context)?.isCurrent != true) return;
    if (needsRefresh && !DateTime.now().isBefore(nextRefresh)) await refreshProgress();
    if (!safeToPresent || state == null ||
        state!.hasSubmittedReview || state!.neverAskAgain) return;
    if (!claimed && (!state!.canPrompt(DateTime.now()) || DateTime.now().isBefore(nextCheck))) return;
    checking = true;
    try {
      if (!claimed) {
        claimed = await service.claimInvitation();
        nextCheck = DateTime.now().add(const Duration(seconds: 30));
      }
      // If navigation changed during the transaction, defer the claimed prompt.
      if (!claimed || !safeToPresent) return;
      final colors = widget.colors;
      final action = await showDialog<_InvitationAction>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: colors.surfaceColor,
          surfaceTintColor: colors.surfaceColor,
          scrollable: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            side: BorderSide(color: colors.borderColor),
          ),
          icon: Icon(Icons.rate_review_outlined, color: colors.primaryColor),
          title: Text(dialogContext.l10n.feedbackInvitationTitle, style: TextStyle(color: colors.primaryColor)),
          content: Text(dialogContext.l10n.feedbackInvitationDescription,
            style: TextStyle(color: colors.secondaryTextColor, height: 1.5)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, _InvitationAction.never),
              style: TextButton.styleFrom(foregroundColor: colors.secondaryTextColor),
              child: Text(dialogContext.l10n.feedbackNeverAsk),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, _InvitationAction.later),
              style: TextButton.styleFrom(foregroundColor: colors.primaryColor),
              child: Text(dialogContext.l10n.feedbackNotNow),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, _InvitationAction.review),
              style: FilledButton.styleFrom(backgroundColor: colors.primaryColor, foregroundColor: colors.backgroundColor),
              child: Text(dialogContext.l10n.feedbackTitle),
            ),
          ],
        ),
      );
      claimed = false;
      if (!mounted) return;
      if (action == _InvitationAction.never) {
        await service.stopInvitations();
      } else if (action == _InvitationAction.review && ModalRoute.of(context)?.isCurrent == true) {
        await Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => AppFeedbackScreen(colors: widget.colors),
        ));
      }
    } catch (error) {
      nextCheck = DateTime.now().add(const Duration(minutes: 1));
      debugPrint('Could not present feedback invitation: $error');
    } finally {
      checking = false;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    timer?.cancel();
    unawaited(subscription?.cancel());
    unawaited(reviewSubscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
