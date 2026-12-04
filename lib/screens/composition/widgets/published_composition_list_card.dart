import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:soundsight/constants/constant.dart';
import 'package:soundsight/localization/localization_extension.dart';
import 'package:soundsight/screens/composition/models/published_composition.dart';
import 'package:soundsight/screens/onboarding/widgets/screen_feature_tour.dart';
import 'package:soundsight/theme/app_theme_colors.dart';

class PublishedCompositionListCard extends StatelessWidget {
  const PublishedCompositionListCard({
    super.key,
    required this.colors,
    required this.composition,
    required this.playCount,
    required this.canUnpublish,
    required this.isUnpublishing,
    required this.isPlaying,
    required this.isPlaybackBusy,
    required this.onOpen,
    required this.onPlay,
    required this.onUnpublish,
  });

  final AppThemeColors colors;
  final PublishedComposition composition;
  final int playCount;
  final bool canUnpublish;
  final bool isUnpublishing;
  final bool isPlaying;
  final bool isPlaybackBusy;
  final VoidCallback onOpen;
  final VoidCallback onPlay;
  final VoidCallback onUnpublish;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: colors.surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        side: BorderSide(color: isPlaying ? colors.primaryColor : colors.borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isUnpublishing ? null : onOpen,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm + AppSpacing.xs,
            vertical: AppSpacing.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              FeatureTourTarget(
                id: 'card_info',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 40,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          buildAvatar(),
                          if (canUnpublish)
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: buildOwnerMenu(context),
                            ),
                        ],
                      ),
                    ),
                    const Gap(AppSpacing.xs),
                    Text(
                      composition.title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.primaryColor,
                        fontSize: AppTextSizes.label,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                    const Gap(AppSpacing.xs / 2),
                    Text(
                      context.l10n.publishedBy(composition.authorName),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colors.secondaryTextColor,
                        fontSize: AppTextSizes.caption,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(AppSpacing.xs),
              buildPlayButton(context),
              buildPlayCount(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildAvatar() {
    final placeholder = Icon(Icons.person_rounded, color: colors.primaryColor);
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: colors.primaryColor.withValues(alpha: 0.06),
        shape: BoxShape.circle,
        border: Border.all(color: colors.borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: composition.authorProfileImageUrl.isEmpty
          ? placeholder
          : Image.network(
              composition.authorProfileImageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => placeholder,
            ),
    );
  }

  Widget buildPlayCount(BuildContext context) {
    final label = context.l10n.publishedPlayCount(playCount);
    return Tooltip(
      message: '$label\n${context.l10n.publishedUniquePlaysTooltip}',
      excludeFromSemantics: true,
      child: Semantics(
        label: label,
        child: ExcludeSemantics(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.headphones_rounded, size: 14, color: colors.secondaryTextColor),
              const Gap(AppSpacing.xs),
              Flexible(child: Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colors.secondaryTextColor,
                  fontSize: AppTextSizes.caption,
                  fontWeight: FontWeight.w500,
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildOwnerMenu(BuildContext context) {
    if (isUnpublishing) {
      return SizedBox(
        width: 40,
        height: 40,
        child: Center(child: SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(strokeWidth: 2, color: colors.primaryColor),
        )),
      );
    }
    return PopupMenuButton<String>(
      enabled: !isPlaybackBusy,
      color: colors.surfaceColor,
      icon: Icon(Icons.more_horiz_rounded, color: colors.secondaryTextColor),
      onSelected: (_) => onUnpublish(),
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'unpublish',
          child: Row(children: [
            Icon(Icons.public_off_rounded, color: colors.destructiveColor, size: AppIconSizes.sm),
            const Gap(AppSpacing.sm),
            Flexible(child: Text(context.l10n.unpublish,
                style: TextStyle(color: colors.destructiveColor))),
          ]),
        ),
      ],
    );
  }

  Widget buildPlayButton(BuildContext context) {
    return FeatureTourTarget(
      id: 'play',
      child: FilledButton(
        onPressed: isUnpublishing || isPlaybackBusy ? null : onPlay,
        style: FilledButton.styleFrom(
          backgroundColor: colors.primaryColor,
          foregroundColor: colors.backgroundColor,
          disabledBackgroundColor: colors.borderColor,
          disabledForegroundColor: colors.secondaryTextColor,
          minimumSize: const Size(0, 40),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm + AppSpacing.xs,
            vertical: AppSpacing.xs,
          ),
          tapTargetSize: MaterialTapTargetSize.padded,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isPlaybackBusy)
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2, color: colors.secondaryTextColor),
              )
            else
              Icon(isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded, size: 20),
            const Gap(AppSpacing.xs),
            Flexible(child: Text(isPlaying ? context.l10n.stop : context.l10n.play,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: AppTextSizes.label, fontWeight: FontWeight.w600),
            )),
          ],
        ),
      ),
    );
  }

}
