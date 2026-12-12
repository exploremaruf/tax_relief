import 'package:material_ui/material_ui.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';
import 'package:tax_relief/app/shared/widgets/circular_back_button.dart';
import 'package:tax_relief/app/shared/widgets/empty_state_widget.dart';
import 'package:tax_relief/app/shared/widgets/sky_background.dart';

class ErrorStateView extends StatelessWidget {
  final VoidCallback? onTryAgain;

  const ErrorStateView({super.key, this.onTryAgain});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final horizontalPadding = screenWidth < 360 ? 16.0 : 20.0;
    final buttonWidth = (screenWidth - 92).clamp(220.0, 340.0);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SkyBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final minHeight =
                  (constraints.maxHeight - 36).clamp(0.0, double.infinity);
              return SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  12,
                  horizontalPadding,
                  24,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: minHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CircularBackButton(),
                        const Expanded(
                          flex: 2,
                          child: SizedBox(height: 24),
                        ),
                        Center(
                          child: EmptyStateWidget(
                            icon: Icons.wifi_off_rounded,
                            title: "You're offline",
                            subtitle:
                                'Check your internet connection and try again. Your documents and chats are safe.',
                            subtitleMaxWidth: 310,
                            action: SizedBox(
                              width: buttonWidth,
                              height: 52,
                              child: ElevatedButton(
                                onPressed: onTryAgain ?? () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.buttonPrimary,
                                  foregroundColor: AppColors.buttonText,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(28),
                                  ),
                                ),
                                child: const Text(
                                  'Try Again',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const Expanded(
                          flex: 5,
                          child: SizedBox(height: 24),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
