import 'package:material_ui/material_ui.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const CustomBottomNav({
    super.key,
    this.currentIndex = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final horizontalMargin = MediaQuery.sizeOf(context).width < 360 ? 12.0 : 18.0;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(horizontalMargin, 12, horizontalMargin, 12),
        child: SizedBox(
          height: 76,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: 64,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryDeep.withValues(alpha: 0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                    BoxShadow(
                      color: AppColors.primaryDeep.withValues(alpha: 0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    _NavBarItem(
                      icon: Icons.home_outlined,
                      activeIcon: Icons.home_rounded,
                      label: 'Home',
                      isActive: currentIndex == 0,
                      onTap: () => onTap?.call(0),
                    ),
                    _NavBarItem(
                      icon: Icons.receipt_long_outlined,
                      activeIcon: Icons.receipt_long_rounded,
                      label: 'Tax Services',
                      isActive: currentIndex == 1,
                      onTap: () => onTap?.call(1),
                    ),
                    const SizedBox(width: 64),
                    _NavBarItem(
                      icon: Icons.description_outlined,
                      activeIcon: Icons.description_rounded,
                      label: 'Documents',
                      isActive: currentIndex == 3,
                      onTap: () => onTap?.call(3),
                    ),
                    _NavBarItem(
                      icon: Icons.person_outline_rounded,
                      activeIcon: Icons.person_rounded,
                      label: 'Account',
                      isActive: currentIndex == 4,
                      onTap: () => onTap?.call(4),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                child: GestureDetector(
                  onTap: () => onTap?.call(2),
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.buttonPrimary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryDeep.withValues(alpha: 0.25),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Center(
                      child: CustomPaint(
                        size: const Size(24, 24),
                        painter: _ChatBubbleIconPainter(
                          color: AppColors.buttonText,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.primary : AppColors.textHint;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isActive ? activeIcon : icon,
                size: 22,
                color: color,
              ),
              const SizedBox(height: 3),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    color: color,
                    height: 1.1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatBubbleIconPainter extends CustomPainter {
  final Color color;

  const _ChatBubbleIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * 0.5, h * 0.14)
      ..cubicTo(w * 0.25, h * 0.14, w * 0.12, h * 0.29, w * 0.12, h * 0.49)
      ..cubicTo(w * 0.12, h * 0.61, w * 0.18, h * 0.71, w * 0.27, h * 0.77)
      ..lineTo(w * 0.22, h * 0.89)
      ..lineTo(w * 0.40, h * 0.82)
      ..cubicTo(w * 0.43, h * 0.83, w * 0.47, h * 0.84, w * 0.50, h * 0.84)
      ..cubicTo(w * 0.75, h * 0.84, w * 0.88, h * 0.69, w * 0.88, h * 0.49)
      ..cubicTo(w * 0.88, h * 0.29, w * 0.75, h * 0.14, w * 0.50, h * 0.14)
      ..close();

    canvas.drawPath(path, strokePaint);

    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    const dotRadius = 1.45;
    final cy = h * 0.49;
    canvas.drawCircle(Offset(w * 0.35, cy), dotRadius, dotPaint);
    canvas.drawCircle(Offset(w * 0.50, cy), dotRadius, dotPaint);
    canvas.drawCircle(Offset(w * 0.65, cy), dotRadius, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _ChatBubbleIconPainter oldDelegate) =>
      oldDelegate.color != color;
}
