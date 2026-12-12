import 'package:material_ui/material_ui.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';
import 'package:tax_relief/app/shared/widgets/circular_back_button.dart';
import 'package:tax_relief/app/shared/widgets/custom_header.dart';
import 'package:tax_relief/app/shared/widgets/empty_state_widget.dart';
import 'package:tax_relief/app/shared/widgets/sky_background.dart';

class NotificationEmptyView extends StatelessWidget {
  const NotificationEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final horizontalPadding = screenWidth < 360 ? 16.0 : 20.0;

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
                  child: const IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircularBackButton(),
                            SizedBox(width: 16),
                            Expanded(
                              child: CustomHeader(
                                title: 'Notifications',
                                size: 20,
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          flex: 2,
                          child: SizedBox(height: 24),
                        ),
                        Center(
                          child: EmptyStateWidget(
                            icon: Icons.notifications_none_rounded,
                            title: 'No notifications yet',
                            subtitle:
                                "We'll let you know about fax updates, your subscription and new tax guides.",
                          ),
                        ),
                        Expanded(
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
