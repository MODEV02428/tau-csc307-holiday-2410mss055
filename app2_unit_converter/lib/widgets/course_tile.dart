import 'package:material_ui/material_ui.dart';

import '../models/course.dart';
import '../theme/app_theme.dart';

/// One row in the rounded course card: soft grade badge, title, units/points
/// and a circular remove button.
class CourseTile extends StatelessWidget {
  const CourseTile({super.key, required this.course, this.onRemove});

  final Course course;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (badgeColor, badgeText) = _gradePalette(course.grade);

    return Material(
      type: MaterialType.transparency,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        horizontalTitleGap: 12,
        minLeadingWidth: 0,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        leading: Container(
          width: 42,
          height: 42,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Text(
            course.grade.label,
            style: TextStyle(
              color: badgeText,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              height: 1,
            ),
          ),
        ),
        title: Text(
          course.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: colors.onSurface,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.1,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(
            '${course.creditUnits} units  •  '
            '${course.qualityPoints.toStringAsFixed(1)} quality points',
            style: TextStyle(
              color: colors.onSurface.withValues(alpha: 0.6),
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        trailing: onRemove == null
            ? null
            : Tooltip(
                message: 'Remove ${course.title}',
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppTheme.plumSoft,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: onRemove,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints.tightFor(
                      width: 34,
                      height: 34,
                    ),
                    style: IconButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: AppTheme.plum,
                      size: 18,
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

(Color, Color) _gradePalette(Grade grade) {
  return switch (grade) {
    Grade.a => (AppTheme.plum, AppTheme.surface),
    Grade.b => (AppTheme.sage, AppTheme.ink),
    Grade.c => (AppTheme.apricot, AppTheme.ink),
    Grade.d || Grade.e => (AppTheme.apricotSoft, AppTheme.plumDeep),
    Grade.f => (AppTheme.errorRed, AppTheme.surface),
  };
}
