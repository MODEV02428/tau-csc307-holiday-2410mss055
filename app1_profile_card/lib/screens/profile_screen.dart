import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/student_profile.dart';
import '../theme/app_theme.dart';
import '../widgets/contact_row.dart';
import '../widgets/id_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onToggleTheme;

  Future<void> _copyToClipboard(
    BuildContext context, {
    required String label,
    required String value,
  }) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          '$label copied',
          style: TextStyle(
            color: isDark ? AppTheme.ink : AppTheme.surface,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: isDark ? AppTheme.darkInk : AppTheme.ink,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        elevation: 0,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final githubValue = '@${myProfile.githubHandle}';

    final profileSection = _ProfileSection(bio: myProfile.bio);

    final contactSection = _ContactSection(
      trailing: 'Tap to copy',
      children: [
        ContactRow(
          icon: Icons.mail_outline_rounded,
          label: 'Email',
          value: myProfile.email,
          onTap: () =>
              _copyToClipboard(context, label: 'Email', value: myProfile.email),
        ),
        ContactRow(
          icon: Icons.phone_outlined,
          label: 'Phone',
          value: myProfile.phone,
          onTap: () => _copyToClipboard(
            context,
            label: 'Phone number',
            value: myProfile.phone,
          ),
        ),
        ContactRow(
          icon: Icons.code_rounded,
          label: 'GitHub',
          value: githubValue,
          onTap: () => _copyToClipboard(
            context,
            label: 'GitHub handle',
            value: githubValue,
          ),
        ),
      ],
    );

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, viewport) {
            final isWidePage = viewport.maxWidth >= 720;
            final horizontal = isWidePage ? 32.0 : 20.0;

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                horizontal,
                isWidePage ? 24 : 12,
                horizontal,
                28,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 960),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Masthead(
                        isDarkMode: isDarkMode,
                        onToggleTheme: onToggleTheme,
                      ),
                      const SizedBox(height: 16),
                      const StudentIdCard(student: myProfile),
                      const SizedBox(height: 22),
                      LayoutBuilder(
                        builder: (context, content) {
                          // Bio and contact sit side by side once there is
                          // enough room; otherwise they stack in reading order.
                          final twoColumns = content.maxWidth >= 720;

                          if (twoColumns) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 5, child: profileSection),
                                const SizedBox(width: 28),
                                Expanded(flex: 6, child: contactSection),
                              ],
                            );
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              profileSection,
                              const SizedBox(height: 18),
                              contactSection,
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      _Colophon(ruleColor: colors.outlineVariant),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Masthead extends StatelessWidget {
  const _Masthead({required this.isDarkMode, required this.onToggleTheme});

  final bool isDarkMode;
  final ValueChanged<bool> onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppTheme.plum, AppTheme.plumDeep],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: AppTheme.plum.withValues(alpha: isDark ? 0.4 : 0.22),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Icon(
            Icons.person_rounded,
            color: AppTheme.surface,
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Student ID',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: 18.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                  height: 1.1,
                ),
              ),
              Text(
                'Digital profile',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colors.onSurface.withValues(alpha: 0.55),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.only(left: 12, right: 3),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isDarkMode ? 'Dark' : 'Light',
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 2),
              Switch(
                key: const Key('themeToggle'),
                value: isDarkMode,
                onChanged: onToggleTheme,
                activeThumbColor: isDark
                    ? AppTheme.darkBackground
                    : AppTheme.surface,
                activeTrackColor: colors.primary,
                inactiveThumbColor: AppTheme.plum,
                inactiveTrackColor: colors.primaryContainer,
                trackOutlineColor: WidgetStatePropertyAll(
                  colors.outlineVariant,
                ),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileSection extends StatelessWidget {
  const _ProfileSection({required this.bio});

  final String bio;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _SectionHeading(title: 'Profile'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: colors.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: AppTheme.plum.withValues(alpha: isDark ? 0.24 : 0.06),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.format_quote_rounded,
                  size: 20,
                  color: colors.onSecondaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  bio,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                    letterSpacing: -0.1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactSection extends StatelessWidget {
  const _ContactSection({required this.trailing, required this.children});

  final String trailing;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeading(
          title: 'Contact',
          trailing: Text(
            trailing,
            style: TextStyle(
              color: colors.onSurface.withValues(alpha: 0.5),
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 10),
        ...children,
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: colors.secondary,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        const SizedBox(width: 9),
        Text(
          title,
          style: TextStyle(
            color: colors.onSurface,
            fontSize: 15.5,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(child: Container(height: 1, color: colors.outlineVariant)),
        if (trailing != null) ...[const SizedBox(width: 12), trailing!],
      ],
    );
  }
}

class _Colophon extends StatelessWidget {
  const _Colophon({required this.ruleColor});

  final Color ruleColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = TextStyle(
      color: colors.onSurface.withValues(alpha: 0.46),
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.2,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(height: 1, color: ruleColor),
        const SizedBox(height: 12),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('CSC 307', style: textStyle),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  width: 3,
                  height: 3,
                  decoration: BoxDecoration(
                    color: colors.secondary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Text('Holiday Practical', style: textStyle),
            ],
          ),
        ),
      ],
    );
  }
}
