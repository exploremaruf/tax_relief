import 'package:material_ui/material_ui.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';
import 'package:tax_relief/app/features/home/widgets/notification_tile.dart';
import 'package:tax_relief/app/shared/widgets/circular_back_button.dart';
import 'package:tax_relief/app/shared/widgets/custom_filter_chips.dart';
import 'package:tax_relief/app/shared/widgets/custom_header.dart';
import 'package:tax_relief/app/shared/widgets/sky_background.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key});

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  int _selectedFilterIndex = 0;

  static const List<String> _filters = [
    'All',
    'Subscription',
    'Fax',
    'Updates',
  ];

  static const List<_NotificationDummyItem> _notifications = [
    _NotificationDummyItem(
      icon: Icons.hourglass_bottom_rounded,
      iconColor: AppColors.warning,
      iconBackgroundColor: AppColors.warningSurface,
      title: 'Free trial ends in 2 hours',
      subtitle: 'Upgrade to keep unlimited AI answers.',
      timeAgo: '2 min',
      isUnread: true,
    ),
    _NotificationDummyItem(
      icon: Icons.print_outlined,
      iconColor: AppColors.error,
      iconBackgroundColor: AppColors.errorBackground,
      title: 'Fax failed: Form 4868',
      subtitle: 'The line was busy. Tap to retry.',
      timeAgo: '1 h',
      isUnread: true,
    ),
    _NotificationDummyItem(
      icon: Icons.check_rounded,
      iconColor: AppColors.success,
      iconBackgroundColor: AppColors.successSurface,
      title: 'Fax delivered: W-9 Request',
      subtitle: 'All 6 pages were delivered.',
      timeAgo: 'Yesterday',
    ),
    _NotificationDummyItem(
      icon: Icons.workspace_premium_outlined,
      iconColor: AppColors.purple,
      iconBackgroundColor: AppColors.purpleSurface,
      title: 'Subscription renews in 3 days',
      subtitle: 'Premium Monthly · \$14.99 on Dec 16.',
      timeAgo: '2 days',
    ),
    _NotificationDummyItem(
      icon: Icons.credit_card_outlined,
      iconColor: AppColors.primary,
      iconBackgroundColor: AppColors.primaryContainerBg,
      title: 'Payment received',
      subtitle: 'Thanks! Your Premium plan is active.',
      timeAgo: 'Nov 16',
    ),
    _NotificationDummyItem(
      icon: Icons.description_outlined,
      iconColor: AppColors.primary,
      iconBackgroundColor: AppColors.primaryContainerBg,
      title: 'New tax guide available',
      subtitle: 'Check out our updated tax guide for 2026.',
      timeAgo: 'Nov 14',
    ),
    _NotificationDummyItem(
      icon: Icons.notifications_none_rounded,
      iconColor: AppColors.textSecondary,
      iconBackgroundColor: AppColors.backgroundMuted,
      title: 'App update 1.2',
      subtitle: 'Faster fax sending and a new documents screen.',
      timeAgo: 'Nov 11',
    ),
  ];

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
              24,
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
                        title: 'Notifications',
                        size: 20,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                CustomFilterChips(
                  items: _filters,
                  selectedIndex: _selectedFilterIndex,
                  onSelected: (index) {
                    setState(() {
                      _selectedFilterIndex = index;
                    });
                  },
                ),
                const SizedBox(height: 18),
                for (var i = 0; i < _notifications.length; i++) ...[
                  NotificationTile(
                    icon: _notifications[i].icon,
                    iconColor: _notifications[i].iconColor,
                    iconBackgroundColor:
                        _notifications[i].iconBackgroundColor,
                    title: _notifications[i].title,
                    subtitle: _notifications[i].subtitle,
                    timeAgo: _notifications[i].timeAgo,
                    isUnread: _notifications[i].isUnread,
                    onTap: () {},
                  ),
                  if (i != _notifications.length - 1)
                    const SizedBox(height: 12),
                ],
                const SizedBox(height: 22),
                Center(
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(16),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        'Mark all as read',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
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

class _NotificationDummyItem {
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;
  final String title;
  final String subtitle;
  final String timeAgo;
  final bool isUnread;

  const _NotificationDummyItem({
    required this.icon,
    required this.iconColor,
    required this.iconBackgroundColor,
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    this.isUnread = false,
  });
}
