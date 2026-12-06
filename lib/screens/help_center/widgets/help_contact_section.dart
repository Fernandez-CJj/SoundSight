import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:soundsight/constants/constant.dart';
import 'package:soundsight/localization/localization_extension.dart';
import 'package:soundsight/theme/app_theme_colors.dart';
import 'package:soundsight/widgets/app_snack_bar.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpContactSection extends StatelessWidget {
  const HelpContactSection({super.key, required this.colors});

  final AppThemeColors colors;

  static const _facebookUrl = 'https://www.facebook.com/profile.php?id=61597465612031';
  static const _supportEmail = 'soundsightar@gmail.com';

  Future<void> _openContact(BuildContext context, Uri uri, String contact) async {
    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
    } catch (error) {
      debugPrint('Could not open contact destination: $error');
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showLatestSnackBar(appSnackBar(
      colors: colors,
      message: context.l10n.helpCenterContactOpenFailed,
      detail: contact,
      type: AppSnackBarType.error,
      duration: const Duration(seconds: 10),
      actionLabel: context.l10n.copy,
      onAction: () async {
        try {
          await Clipboard.setData(ClipboardData(text: contact));
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showLatestSnackBar(appSnackBar(
            colors: colors,
            message: context.l10n.helpCenterContactCopied,
            type: AppSnackBarType.success,
          ));
        } catch (_) {
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showLatestSnackBar(appSnackBar(
            colors: colors,
            message: context.l10n.helpCenterContactCopyFailed,
            type: AppSnackBarType.error,
          ));
        }
      },
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      top: false,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              const SizedBox(height: AppSpacing.sm),
              Semantics(
                header: true,
                child: Text(
                  l10n.helpCenterContactHeading,
                  style: TextStyle(
                    color: colors.primaryColor,
                    fontSize: AppTextSizes.display,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.helpCenterContactIntroduction,
                style: TextStyle(
                  color: colors.secondaryTextColor,
                  fontSize: AppTextSizes.label,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              _ContactCard(
                title: l10n.helpCenterFacebook,
                subtitle: 'SoundSight',
                icon: Icons.facebook_rounded,
                iconColor: const Color(0xFF1877F2),
                colors: colors,
                onTap: () => _openContact(context, Uri.parse(_facebookUrl), _facebookUrl),
              ),
              const SizedBox(height: AppSpacing.sm),
              _ContactCard(
                title: l10n.helpCenterGmail,
                subtitle: _supportEmail,
                icon: Icons.mail_outline_rounded,
                iconColor: const Color(0xFFEA4335),
                colors: colors,
                onTap: () => _openContact(context, Uri(
                  scheme: 'mailto',
                  path: _supportEmail,
                  query: 'subject=${Uri.encodeComponent('SoundSight Support')}',
                ), _supportEmail),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.colors,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final AppThemeColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: colors.surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: colors.borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(AppSpacing.md),
        leading: Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: colors.isDarkMode ? 0.18 : 0.08),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Icon(icon, size: AppIconSizes.md, color: iconColor),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: colors.primaryColor,
            fontSize: AppTextSizes.body,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xs),
          child: Text(
            subtitle,
            style: TextStyle(
              color: colors.secondaryTextColor,
              fontSize: AppTextSizes.label,
              height: 1.4,
            ),
          ),
        ),
        trailing: Icon(Icons.open_in_new_rounded, color: colors.secondaryTextColor, size: AppIconSizes.sm),
      ),
    );
  }
}
