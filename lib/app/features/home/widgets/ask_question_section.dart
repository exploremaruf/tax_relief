import 'package:material_ui/material_ui.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';
import 'package:tax_relief/app/shared/widgets/custom_header.dart';

class AskQuestionSection extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onSuggestionTap;
  final VoidCallback? onSendTap;
  final VoidCallback? onMicTap;
  final VoidCallback? onAddTap;
  final VoidCallback? onMoreTap;

  const AskQuestionSection({
    super.key,
    this.controller,
    this.onSuggestionTap,
    this.onSendTap,
    this.onMicTap,
    this.onAddTap,
    this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "WHAT'S ON YOUR MIND?",
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.9,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 6),
        const CustomHeader(
          title: 'Ask Your\nTax Question',
          size: 32,
          textAlign: TextAlign.start,
          height: 1.12,
          letterSpacing: -0.5,
        ),
        const SizedBox(height: 10),
        const Text(
          'Get instant answer to your tax-related questions',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.textSecondary,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 18),
        Container(
          height: 58,
          padding: const EdgeInsets.only(left: 14, right: 9),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryDeep.withValues(alpha: 0.06),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              InkWell(
                onTap: onAddTap,
                borderRadius: BorderRadius.circular(20),
                child: const Padding(
                  padding: EdgeInsets.all(6),
                  child: Icon(
                    Icons.add,
                    size: 22,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Localizations.override(
                  context: context,
                  delegates: const [DefaultMaterialLocalizations.delegate],
                  child: TextField(
                    controller: controller,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textPrimary,
                    ),
                    cursorColor: AppColors.primary,
                    decoration: const InputDecoration(
                      hintText: 'Ask for anything',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textHint,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: onMicTap,
                borderRadius: BorderRadius.circular(20),
                child: const Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(
                    Icons.mic_none_rounded,
                    size: 22,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: onSendTap,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppColors.buttonPrimary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.send_rounded,
                    size: 18,
                    color: AppColors.buttonText,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: [
              _PromptChip(
                icon: Icons.search_rounded,
                iconColor: AppColors.textSecondary,
                label: 'How can I reduce my income tax?',
                onTap: () =>
                    onSuggestionTap?.call('How can I reduce my income tax?'),
              ),
              const SizedBox(width: 6),
              _PromptChip(
                icon: Icons.auto_awesome,
                iconColor: AppColors.warning,
                label: 'Tax deduction?',
                onTap: () => onSuggestionTap?.call('Tax deduction?'),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: onMoreTap,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: AppColors.buttonPrimary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.more_horiz,
                    size: 16,
                    color: AppColors.buttonText,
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

class _PromptChip extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback? onTap;

  const _PromptChip({
    required this.icon,
    required this.iconColor,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(24),
      shadowColor: AppColors.shadow,
      elevation: 1.5,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 14, color: iconColor),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
