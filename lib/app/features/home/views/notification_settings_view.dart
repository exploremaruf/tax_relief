import 'package:material_ui/material_ui.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';
import 'package:tax_relief/app/shared/widgets/circular_back_button.dart';
import 'package:tax_relief/app/shared/widgets/custom_header.dart';
import 'package:tax_relief/app/shared/widgets/sky_background.dart';
import 'package:tax_relief/app/shared/widgets/toggle_switch_tile.dart';

class NotificationSettingsView extends StatefulWidget {
  const NotificationSettingsView({super.key});

  @override
  State<NotificationSettingsView> createState() =>
      _NotificationSettingsViewState();
}

class _NotificationSettingsViewState extends State<NotificationSettingsView> {
  final List<_NotificationSettingItem> _pushSettings = [
    _NotificationSettingItem(
      title: 'Fax updates',
      subtitle: 'Sent, delivered and failed faxes.',
      enabled: true,
    ),
    _NotificationSettingItem(
      title: 'Subscription & billing',
      subtitle: 'Trial ending, renewals and payments.',
      enabled: true,
    ),
    _NotificationSettingItem(
      title: 'Tax deadlines',
      subtitle: 'Reminders before key IRS dates.',
      enabled: true,
    ),
    _NotificationSettingItem(
      title: 'New articles',
      subtitle: 'When a new tax guide is published.',
      enabled: false,
    ),
    _NotificationSettingItem(
      title: 'App updates',
      subtitle: 'New features and improvements.',
      enabled: false,
    ),
  ];

  bool _marketingEmails = true;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final horizontalPadding = screenWidth < 360 ? 16.0 : 20.0;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SkyBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              12,
              horizontalPadding,
              28,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    CircularBackButton(),
                    SizedBox(width: 16),
                    Expanded(
                      child: CustomHeader(
                        title: 'Notification Settings',
                        size: 20,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const _SectionLabel(label: 'PUSH NOTIFICATIONS'),
                const SizedBox(height: 12),
                _SettingsCardGroup(
                  children: [
                    for (var i = 0; i < _pushSettings.length; i++) ...[
                      ToggleSwitchTile(
                        title: _pushSettings[i].title,
                        subtitle: _pushSettings[i].subtitle,
                        value: _pushSettings[i].enabled,
                        onChanged: (value) {
                          setState(() {
                            _pushSettings[i].enabled = value;
                          });
                        },
                      ),
                      if (i != _pushSettings.length - 1)
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 18),
                          child: Divider(
                            height: 1,
                            thickness: 1,
                            color: AppColors.divider,
                          ),
                        ),
                    ],
                  ],
                ),
                const SizedBox(height: 24),
                const _SectionLabel(label: 'EMAIL'),
                const SizedBox(height: 12),
                _SettingsCardGroup(
                  children: [
                    ToggleSwitchTile(
                      title: 'Marketing emails',
                      subtitle: 'Tips, tax deadlines and product news.',
                      value: _marketingEmails,
                      onChanged: (value) {
                        setState(() {
                          _marketingEmails = value;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'You can also turn notifications off in your device settings.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textHint,
                        height: 1.4,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.9,
        color: AppColors.textSecondary.withValues(alpha: 0.78),
      ),
    );
  }
}

class _SettingsCardGroup extends StatelessWidget {
  final List<Widget> children;

  const _SettingsCardGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDeep.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: AppColors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: children,
        ),
      ),
    );
  }
}

class _NotificationSettingItem {
  final String title;
  final String subtitle;
  bool enabled;

  _NotificationSettingItem({
    required this.title,
    required this.subtitle,
    required this.enabled,
  });
}
