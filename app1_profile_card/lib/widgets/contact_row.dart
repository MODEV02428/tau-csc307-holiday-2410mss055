import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// A rounded contact tile built on [ListTile]: tinted icon tile on the left,
/// label above the value, and a soft copy button on the right. Tapping the
/// row copies the value.
class ContactRow extends StatelessWidget {
  const ContactRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: colors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.tileRadius),
          side: BorderSide(color: colors.outlineVariant),
        ),
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 2,
          ),
          horizontalTitleGap: 12,
          minLeadingWidth: 0,
          splashColor: colors.secondary.withValues(alpha: 0.14),
          leading: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: colors.secondaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 18, color: colors.onSecondaryContainer),
          ),
          title: Text(
            label,
            style: TextStyle(
              color: colors.onSurface.withValues(alpha: 0.58),
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
              height: 1.2,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              value,
              style: TextStyle(
                color: colors.onSurface,
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                height: 1.25,
                letterSpacing: -0.1,
              ),
            ),
          ),
          trailing: Tooltip(
            message: 'Copy $label',
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.copy_rounded,
                size: 14,
                color: colors.onPrimaryContainer.withValues(alpha: 0.82),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
