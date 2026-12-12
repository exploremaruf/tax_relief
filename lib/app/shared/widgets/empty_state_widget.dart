import 'package:material_ui/material_ui.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';
import 'package:tax_relief/app/shared/widgets/custom_header.dart';

class EmptyStateWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color? iconColor;
  final Color? badgeColor;
  final double badgeSize;
  final double iconSize;
  final double subtitleMaxWidth;
  final Widget? action;

  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor,
    this.badgeColor,
    this.badgeSize = 86,
    this.iconSize = 36,
    this.subtitleMaxWidth = 290,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: badgeSize,
          height: badgeSize,
          decoration: BoxDecoration(
            color: badgeColor ?? AppColors.primaryContainerBg,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Icon(
              icon,
              size: iconSize,
              color: iconColor ?? AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 26),
        CustomHeader(
          title: title,
          size: 20,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: subtitleMaxWidth),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
              color: AppColors.textSecondary,
              height: 1.45,
            ),
          ),
        ),
        if (action != null) ...[
          const SizedBox(height: 28),
          action!,
        ],
      ],
    );
  }
}
