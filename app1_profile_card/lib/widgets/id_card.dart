import 'package:material_ui/material_ui.dart';

import '../models/student.dart';
import '../theme/app_theme.dart';

/// A soft modern ID card: a rounded plum banner with an overlapping circular
/// avatar, centred name, level pill, department and a tinted matric panel.
class StudentIdCard extends StatelessWidget {
  const StudentIdCard({super.key, required this.student});

  final StudentProfile student;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 680;
        final isSmall = constraints.maxWidth < 340;
        final headerHeight = isWide ? 108.0 : 76.0;
        final avatarRadius = isWide ? 54.0 : 38.0;
        final avatarSize = avatarRadius * 2 + 8;

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppTheme.cardRadius),
            border: Border.all(color: colors.outlineVariant, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: AppTheme.plum.withValues(alpha: isDark ? 0.35 : 0.10),
                blurRadius: 32,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  _HeroBanner(height: headerHeight, isWide: isWide),
                  Positioned(
                    top: headerHeight - avatarSize / 2,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: _InitialsAvatar(
                        initials: student.initials,
                        radius: avatarRadius,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: avatarSize / 2 + (isWide ? 16 : 12)),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  isWide ? 36 : 18,
                  0,
                  isWide ? 36 : 18,
                  isWide ? 26 : 18,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      student.fullName,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: colors.onSurface,
                        fontSize: isWide ? 48 : (isSmall ? 28 : 32),
                        fontWeight: FontWeight.w900,
                        height: 1.04,
                        letterSpacing: isWide ? -1.8 : -1.1,
                      ),
                    ),
                    SizedBox(height: isWide ? 16 : 10),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        _LevelPill(level: student.level),
                        Text(
                          student.department,
                          style: TextStyle(
                            color: colors.onSurface.withValues(alpha: 0.72),
                            fontSize: isWide ? 17 : 15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.1,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: isWide ? 18 : 14),
                    _MatricPanel(
                      matricNumber: student.matricNumber,
                      isSmall: isSmall,
                      isWide: isWide,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.height, required this.isWide});

  final double height;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.plumDeep, AppTheme.plum],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppTheme.cardRadius),
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppTheme.cardRadius),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -26,
              top: -32,
              child: Container(
                width: 124,
                height: 124,
                decoration: BoxDecoration(
                  color: AppTheme.apricot.withValues(alpha: 0.22),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: 74,
              bottom: -34,
              child: Container(
                width: 86,
                height: 86,
                decoration: BoxDecoration(
                  color: AppTheme.surface.withValues(alpha: 0.09),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                isWide ? 28 : 20,
                isWide ? 22 : 18,
                isWide ? 28 : 20,
                0,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      'STUDENT DIGITAL ID',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppTheme.surface.withValues(alpha: 0.86),
                        fontSize: isWide ? 12 : 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: isWide ? 1.5 : 1.1,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.surface.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: AppTheme.surface.withValues(alpha: 0.26),
                      ),
                    ),
                    child: const Text(
                      'TAU',
                      style: TextStyle(
                        color: AppTheme.surface,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InitialsAvatar extends StatelessWidget {
  const _InitialsAvatar({required this.initials, required this.radius});

  final String initials;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Semantics(
      label: 'Profile avatar',
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppTheme.plum.withValues(alpha: isDark ? 0.5 : 0.2),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: CircleAvatar(
          radius: radius,
          backgroundColor: AppTheme.plum,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: radius * 0.2),
              child: Text(
                initials,
                maxLines: 1,
                style: TextStyle(
                  color: AppTheme.surface,
                  fontSize: radius * 0.74,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.2,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LevelPill extends StatelessWidget {
  const _LevelPill({required this.level});

  final String level;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colors.secondaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        level,
        style: TextStyle(
          color: colors.onSecondaryContainer,
          fontSize: 12,
          fontWeight: FontWeight.w800,
          height: 1.05,
        ),
      ),
    );
  }
}

class _MatricPanel extends StatelessWidget {
  const _MatricPanel({
    required this.matricNumber,
    required this.isSmall,
    required this.isWide,
  });

  final String matricNumber;
  final bool isSmall;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 18 : 14,
        vertical: isWide ? 13 : 10,
      ),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Text(
            'Matric no.',
            style: TextStyle(
              color: colors.onPrimaryContainer.withValues(alpha: 0.72),
              fontSize: isSmall ? 11 : 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              matricNumber,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: colors.onPrimaryContainer,
                fontSize: isSmall ? 14 : 16,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.4,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
