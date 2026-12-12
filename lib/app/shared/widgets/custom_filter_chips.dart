import 'package:material_ui/material_ui.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';

class CustomFilterChips extends StatelessWidget {
  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int>? onSelected;

  const CustomFilterChips({
    super.key,
    required this.items,
    required this.selectedIndex,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            GestureDetector(
              onTap: () => onSelected?.call(i),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: selectedIndex == i
                      ? AppColors.buttonPrimary
                      : AppColors.surface,
                  borderRadius: BorderRadius.circular(22),
                  border: selectedIndex == i
                      ? null
                      : Border.all(color: AppColors.border),
                ),
                child: Text(
                  items[i],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: selectedIndex == i
                        ? FontWeight.w600
                        : FontWeight.w500,
                    color: selectedIndex == i
                        ? AppColors.textOnDark
                        : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
            if (i != items.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}
