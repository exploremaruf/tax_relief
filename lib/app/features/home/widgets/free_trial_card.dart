import 'package:material_ui/material_ui.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';

class FreeTrialCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String remainingTime;
  final String buttonText;
  final VoidCallback? onUpgradeTap;

  const FreeTrialCard({
    super.key,
    this.title = 'Free Trial Active',
    this.subtitle = 'Enjoy Premium features',
    this.remainingTime = '23h 45m left',
    this.buttonText = 'Upgrade Plan',
    this.onUpgradeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primaryDeep,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDeep.withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Positioned(
              top: -42,
              right: -28,
              child: Container(
                width: 170,
                height: 170,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.85),
                      AppColors.primaryDark.withValues(alpha: 0.45),
                      AppColors.primaryDeep.withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 44,
                    height: 36,
                    child: CustomPaint(painter: _CrownPainter()),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textOnDark,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              subtitle,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textOnDark.withValues(
                                  alpha: 0.72,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Icon(
                                  Icons.history_rounded,
                                  size: 18,
                                  color: AppColors.textOnDark.withValues(
                                    alpha: 0.85,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    remainingTime,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textOnDark,
                                      height: 1.2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Material(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(24),
                        child: InkWell(
                          onTap: onUpgradeTap,
                          borderRadius: BorderRadius.circular(24),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 11,
                            ),
                            child: Text(
                              buttonText,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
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

class _CrownPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bodyPath = Path()
      ..moveTo(w * 0.14, h * 0.74)
      ..lineTo(w * 0.06, h * 0.30)
      ..lineTo(w * 0.32, h * 0.48)
      ..lineTo(w * 0.50, h * 0.14)
      ..lineTo(w * 0.68, h * 0.48)
      ..lineTo(w * 0.94, h * 0.30)
      ..lineTo(w * 0.86, h * 0.74)
      ..quadraticBezierTo(w * 0.50, h * 0.84, w * 0.14, h * 0.74)
      ..close();

    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.crownGoldLight,
          AppColors.crownGold,
          AppColors.crownGoldDark,
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    canvas.drawPath(bodyPath, bodyPaint);

    final highlightPath = Path()
      ..moveTo(w * 0.32, h * 0.48)
      ..lineTo(w * 0.50, h * 0.14)
      ..lineTo(w * 0.50, h * 0.78)
      ..lineTo(w * 0.14, h * 0.74)
      ..close();

    canvas.drawPath(
      highlightPath,
      Paint()
        ..color = AppColors.crownGoldLight.withValues(alpha: 0.25),
    );

    final rimPath = Path()
      ..moveTo(w * 0.14, h * 0.80)
      ..quadraticBezierTo(w * 0.50, h * 0.90, w * 0.86, h * 0.80)
      ..lineTo(w * 0.84, h * 0.89)
      ..quadraticBezierTo(w * 0.50, h * 0.99, w * 0.16, h * 0.89)
      ..close();

    canvas.drawPath(
      rimPath,
      Paint()
        ..shader = const LinearGradient(
          colors: [
            AppColors.crownGoldDark,
            AppColors.crownGold,
            AppColors.crownGoldLight,
          ],
        ).createShader(Rect.fromLTWH(0, h * 0.75, w, h * 0.25)),
    );

    final tipPaint = Paint()..color = AppColors.crownGoldLight;
    canvas.drawCircle(Offset(w * 0.06, h * 0.27), 2.8, tipPaint);
    canvas.drawCircle(Offset(w * 0.50, h * 0.11), 3.3, tipPaint);
    canvas.drawCircle(Offset(w * 0.94, h * 0.27), 2.8, tipPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
