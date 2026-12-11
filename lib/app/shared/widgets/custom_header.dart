import 'package:material_ui/material_ui.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';

class CustomHeader extends StatelessWidget {
  final String title;
  final double size;
  final TextAlign textAlign;
  final double height;
  final Color? color;
  final double letterSpacing;

  const CustomHeader({
    super.key,
    required this.title,
    required this.size,
    this.textAlign = TextAlign.center,
    this.height = 1.2,
    this.color,
    this.letterSpacing = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w800,
        height: height,
        letterSpacing: letterSpacing,
        color: color ?? AppColors.textPrimary,
      ),
      textAlign: textAlign,
    );
  }
}
