import 'package:soundsight/screens/onboarding/widgets/screen_feature_tour.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:soundsight/widgets/app_snack_bar.dart';
import 'package:gap/gap.dart';
import 'package:soundsight/constants/constant.dart';
import 'package:soundsight/localization/localization_extension.dart';
import 'package:soundsight/screens/composition/controllers/published_composition_playback_controller.dart';
import 'package:soundsight/screens/composition/services/composition_publish_service.dart';
import 'package:soundsight/screens/composition/models/published_composition.dart';
import 'package:soundsight/screens/composition/widgets/published_composition_list_card.dart';
import 'package:soundsight/screens/composition/services/published_composition_feed_service.dart';
import 'package:soundsight/screens/composition/screens/published_composition_viewer_screen.dart';
import 'package:soundsight/screens/composition/dialogs/unpublish_composition_dialog.dart';
import 'package:soundsight/theme/app_theme_colors.dart';
import 'package:soundsight/widgets/drawer.dart';

enum PublishedCompositionSort { mostPlayed, newest }

class PublishedCompositionsScreen extends StatefulWidget {
  const PublishedCompositionsScreen({
    super.key,
    this.isDarkMode,
  });

  final bool? isDarkMode;

  @override
  State<PublishedCompositionsScreen> createState() =>
      _PublishedCompositionsScreenState();
}

class _PublishedCompositionsScreenState
    extends State<PublishedCompositionsScreen> {
  final PublishedCompositionFeedService feedService =
      PublishedCompositionFeedService();
  final CompositionPublishService publishService =
      CompositionPublishService();
  final PublishedCompositionPlaybackController playbackController =
      PublishedCompositionPlaybackController();

  final Set<String> unpublishingCompositionIds = {};

  PublishedComposition? _tutorialComposition;
  late bool isDarkMode;
  late final String? userId;

  Stream<PublishedCompositionFeed>? compositionsStream;
  PublishedCompositionSort selectedSort = PublishedCompositionSort.mostPlayed;

  @override
  void initState() {
    super.initState();

    isDarkMode = widget.isDarkMode ?? false;
    userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId != null) {
      compositionsStream = feedService.watch();
    }

    playbackController.addListener(updatePlaybackState);
    loadTheme();
  }

  @override
  void dispose() {
    playbackController.removeListener(updatePlaybackState);
    playbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppThemeColors.fromDarkMode(isDarkMode);

    return ScreenFeatureTour(featureId: 'published_compositions', key: ValueKey('published_compositions'), colors: colors, canStart: () => !playbackController.isBusy && playbackController.playingVersionId == null, openNext: _openTutorialItem, nextScreens: const {'published_details'}, canContinue: () => _tutorialComposition != null, child: Scaffold(
      backgroundColor: colors.backgroundColor,
      appBar: AppBar(
        backgroundColor: colors.backgroundColor,
        foregroundColor: colors.primaryColor,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(
          context.l10n.drawerPublishedCompositions,
          style: const TextStyle(
            fontSize: AppTextSizes.sectionTitle,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      drawer: AppDrawer(
        isDarkMode: isDarkMode,
        activeItem: DrawerItem.publishedCompositions,
        onDarkModeChanged: (value) {
          setState(() {
            isDarkMode = value;
          });
        },
      ),
      body: compositionsStream == null
          ? buildSignedOutState(colors)
          : StreamBuilder<PublishedCompositionFeed>(
              stream: compositionsStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: colors.primaryColor,
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return buildErrorState(colors);
                }

                final feed = snapshot.data;
                final compositions = List<PublishedComposition>.from(
                  feed?.compositions ?? const <PublishedComposition>[],
                );
                if (feed != null) {
                  compositions.sort((first, second) {
                    final firstIsOwn = first.ownerId == userId;
                    final secondIsOwn = second.ownerId == userId;
                    if (firstIsOwn != secondIsOwn) return firstIsOwn ? -1 : 1;

                    if (!firstIsOwn &&
                        selectedSort == PublishedCompositionSort.mostPlayed) {
                      final playsOrder = feed.playsFor(second).compareTo(
                        feed.playsFor(first),
                      );
                      if (playsOrder != 0) return playsOrder;
                    }

                    final firstDate = first.publishedAt;
                    final secondDate = second.publishedAt;
                    if (firstDate == null && secondDate != null) return 1;
                    if (firstDate != null && secondDate == null) return -1;
                    if (firstDate != null && secondDate != null) {
                      final dateOrder = secondDate.compareTo(firstDate);
                      if (dateOrder != 0) return dateOrder;
                    }
                    return first.id.compareTo(second.id);
                  });
                }

                _tutorialComposition = compositions.isEmpty ? null : compositions.first;
                if (feed == null) {
                  return buildEmptyState(colors);
                }

                return buildCompositionList(
                  colors,
                  compositions,
                  feed,
                );
              },
            ),
    ));
  }

  Future<Object?> _openTutorialItem() async {
    final item = _tutorialComposition;
    if (item == null || !mounted) return null;
    final colors = AppThemeColors.fromDarkMode(isDarkMode);
    return Navigator.of(context).push<Object?>(MaterialPageRoute<Object?>(
      builder: (_) => PublishedCompositionViewerScreen(colors: colors, composition: item),
    ));
  }

  Widget buildCompositionList(
    AppThemeColors colors,
    List<PublishedComposition> compositions,
    PublishedCompositionFeed feed,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final contentWidth = constraints.maxWidth - AppSpacing.md * 2;
        final useTwoColumns = contentWidth >= 320 &&
            MediaQuery.textScalerOf(context).scale(AppTextSizes.body) <= 20;
        final columns = useTwoColumns ? 2 : 1;
        final rowCount = (compositions.length + columns - 1) ~/ columns;

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.xl,
          ),
          itemCount: compositions.isEmpty ? 2 : rowCount + 1,
          separatorBuilder: (_, _) => const Gap(AppSpacing.sm),
          itemBuilder: (context, index) {
            if (index == 0) {
              return buildListHeader(colors, compositions.length);
            }
            if (compositions.isEmpty) return buildEmptyState(colors);

            final firstIndex = (index - 1) * columns;
            final first = compositions[firstIndex];
            final firstCard = buildCompositionCard(colors, first, feed.playsFor(first));
            if (!useTwoColumns) return firstCard;

            final second = firstIndex + 1 < compositions.length
                ? compositions[firstIndex + 1]
                : null;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: firstCard),
                const Gap(AppSpacing.sm),
                Expanded(
                  child: second == null
                      ? const SizedBox.shrink()
                      : buildCompositionCard(colors, second, feed.playsFor(second)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget buildCompositionCard(
    AppThemeColors colors,
    PublishedComposition composition,
    int playCount,
  ) {
    return PublishedCompositionListCard(
          key: ValueKey(composition.id),
          colors: colors,
          composition: composition,
          playCount: playCount,
          canUnpublish: composition.ownerId == userId,
          isUnpublishing: unpublishingCompositionIds.contains(
            composition.id,
          ),
          isPlaying: playbackController.isPlaying(composition),
          isPlaybackBusy: playbackController.isBusyFor(composition),
          onOpen: () {
            openComposition(colors, composition);
          },
          onPlay: () {
            playComposition(composition);
          },
          onUnpublish: () {
            unpublishComposition(colors, composition);
          },
    );
  }

  Widget buildListHeader(
    AppThemeColors colors,
    int compositionCount,
  ) {
    return Row(
      children: [
        Expanded(
          child: Semantics(
            label: context.l10n.publishedCompositionCount(compositionCount),
            child: ExcludeSemantics(
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      context.l10n.publishedCompositionsLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.primaryColor,
                        fontSize: AppTextSizes.label,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Gap(AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.primaryColor.withValues(alpha: 0.07),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Text(
                      '$compositionCount',
                      style: TextStyle(
                        color: colors.primaryColor,
                        fontSize: AppTextSizes.caption,
                        fontWeight: FontWeight.w700,
                        height: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const Gap(AppSpacing.sm),
        FeatureTourTarget(
          id: 'sort',
          child: OutlinedButton(
            onPressed: () => showCompositionFilters(colors),
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.primaryColor,
              side: BorderSide(color: colors.borderColor),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.tune_rounded, size: 18),
                const Gap(AppSpacing.xs),
                Text(context.l10n.practiceResultsFilters),
                if (selectedSort != PublishedCompositionSort.mostPlayed) ...[
                  const Gap(AppSpacing.xs),
                  Container(
                    width: 20,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '1',
                      style: TextStyle(
                        color: colors.backgroundColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> showCompositionFilters(AppThemeColors colors) async {
    var pendingSort = selectedSort;
    final result = await showModalBottomSheet<PublishedCompositionSort>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: colors.surfaceColor,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      clipBehavior: Clip.antiAlias,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, refreshSheet) => SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        sheetContext.l10n.practiceResultsFilterAndSort,
                        style: TextStyle(
                          color: colors.primaryColor,
                          fontSize: AppTextSizes.sectionTitle,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: sheetContext.l10n.practiceResultsCloseFilters,
                      onPressed: () => Navigator.of(sheetContext).pop(),
                      icon: const Icon(Icons.close_rounded),
                      color: colors.primaryColor,
                    ),
                  ],
                ),
                Divider(height: 1, color: colors.borderColor),
                const Gap(AppSpacing.md),
                Text(
                  sheetContext.l10n.publishedSortLabel,
                  style: TextStyle(color: colors.primaryColor, fontWeight: FontWeight.w700),
                ),
                const Gap(AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: PublishedCompositionSort.values.map((sort) {
                    final selected = pendingSort == sort;
                    return ChoiceChip(
                      selected: selected,
                      showCheckmark: false,
                      label: Text(sort == PublishedCompositionSort.mostPlayed
                          ? sheetContext.l10n.publishedSortMostPlayed
                          : sheetContext.l10n.publishedSortNewest),
                      onSelected: (_) => refreshSheet(() => pendingSort = sort),
                      selectedColor: colors.primaryColor,
                      backgroundColor: colors.backgroundColor,
                      side: BorderSide(color: colors.borderColor),
                      labelStyle: TextStyle(
                        color: selected ? colors.backgroundColor : colors.primaryColor,
                        fontWeight: FontWeight.w700,
                      ),
                    );
                  }).toList(growable: false),
                ),
                const Gap(AppSpacing.md),
                Divider(height: 1, color: colors.borderColor),
                const Gap(AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => refreshSheet(() => pendingSort = PublishedCompositionSort.mostPlayed),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colors.primaryColor,
                          side: BorderSide(color: colors.borderColor),
                        ),
                        child: Text(sheetContext.l10n.practiceResultsReset, textAlign: TextAlign.center),
                      ),
                    ),
                    const Gap(AppSpacing.sm),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => Navigator.of(sheetContext).pop(pendingSort),
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.primaryColor,
                          foregroundColor: colors.backgroundColor,
                        ),
                        child: Text(sheetContext.l10n.practiceResultsApplyFilters, textAlign: TextAlign.center),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (!mounted || result == null || result == selectedSort) return;
    setState(() => selectedSort = result);
  }

  Widget buildEmptyState(AppThemeColors colors) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 82,
              height: 82,
              decoration: BoxDecoration(
                color: colors.surfaceColor,
                shape: BoxShape.circle,
                border: Border.all(color: colors.borderColor),
              ),
              child: Icon(
                Icons.public_rounded,
                color: colors.primaryColor,
                size: AppIconSizes.xl,
              ),
            ),
            const Gap(AppSpacing.lg),
            FeatureTourTarget(id: 'empty', child: Text(
              context.l10n.noPublishedCompositions,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.primaryColor,
                fontSize: AppTextSizes.sectionTitle,
                fontWeight: FontWeight.w700,
              ),
            )),
            const Gap(AppSpacing.sm),
            Text(
              context.l10n.noPublishedCompositionsDescription,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.secondaryTextColor,
                fontSize: AppTextSizes.label,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildErrorState(AppThemeColors colors) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_outlined,
              color: colors.secondaryTextColor,
              size: AppIconSizes.xl,
            ),
            const Gap(AppSpacing.md),
            Text(
              context.l10n.publishedCompositionsLoadFailed,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.primaryColor,
                fontSize: AppTextSizes.body,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Gap(AppSpacing.xs),
            Text(
              context.l10n.checkConnectionFirestorePermissions,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.secondaryTextColor,
                fontSize: AppTextSizes.label,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSignedOutState(AppThemeColors colors) {
    return Center(
      child: Text(
        context.l10n.signInForPublishedCompositions,
        style: TextStyle(
          color: colors.secondaryTextColor,
          fontSize: AppTextSizes.body,
        ),
      ),
    );
  }

  Future<void> loadTheme() async {
    if (userId == null) return;

    final userDocument = await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .get();

    final theme = userDocument.data()?['theme'] ?? 'light';

    if (!mounted) return;

    setState(() {
      isDarkMode = theme == 'dark';
    });
  }

  void openComposition(
    AppThemeColors colors,
    PublishedComposition composition,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PublishedCompositionViewerScreen(
          colors: colors,
          composition: composition,
        ),
      ),
    );
  }

  Future<void> unpublishComposition(
    AppThemeColors colors,
    PublishedComposition composition,
  ) async {
    if (composition.ownerId != userId) return;

    final shouldUnpublish = await showDialog<bool>(
      context: context,
      builder: (_) {
        return UnpublishCompositionDialog(
          colors: colors,
          compositionTitle: composition.title,
        );
      },
    );

    if (shouldUnpublish != true || !mounted) return;

    setState(() {
      unpublishingCompositionIds.add(composition.id);
    });

    final loadingDialog = showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return UnpublishingCompositionDialog(
          colors: colors,
        );
      },
    );

    var resultMessage = context.l10n.compositionUnpublishFailed;

    try {
      await publishService.unpublishComposition(
        compositionId: composition.compositionId,
      );

      if (!mounted) return;

      resultMessage = context.l10n.publishedCompositionUnpublished(
        composition.title,
      );
    } catch (error, stackTrace) {
      debugPrint('Unpublishing failed: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      if (mounted) {
        Navigator.of(context, rootNavigator: true).pop();
        await loadingDialog;

        setState(() {
          unpublishingCompositionIds.remove(composition.id);
        });
      }
    }

    if (!mounted) return;

    showMessage(resultMessage);
  }

  Future<void> playComposition(
    PublishedComposition composition,
  ) async {
    final resultMessage = await playbackController.togglePlayback(
      composition,
      onPlaybackStarted: () {
        showMessage(context.l10n.communityPlaying(composition.title));
      },
    );

    if (!mounted || resultMessage == null) return;

    final localizedMessage = switch (resultMessage) {
      'Playback stopped.' => context.l10n.communityPlaybackStopped,
      'This version has no playback data. Republish it first.' =>
        context.l10n.communityNoPlaybackData,
      _ => context.l10n.communityPlaybackFailed,
    };

    showMessage(localizedMessage, type: AppSnackBarType.error);
  }

  void updatePlaybackState() {
    if (mounted) {
      setState(() {});
    }
  }

  void showMessage(
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
  }) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      .showLatestSnackBar(
        appSnackBar(
          colors: AppThemeColors.fromDarkMode(isDarkMode),
          message: message,
          type: type,
        ),
      );
  }
}
