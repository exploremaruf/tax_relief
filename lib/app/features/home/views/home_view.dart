import 'package:material_ui/material_ui.dart';
import 'package:tax_relief/app/core/constants/app_colors.dart';
import 'package:tax_relief/app/core/constants/image_strings.dart';
import 'package:tax_relief/app/features/home/widgets/ask_question_section.dart';
import 'package:tax_relief/app/features/home/widgets/free_trial_card.dart';
import 'package:tax_relief/app/features/home/widgets/recent_activity_tile.dart';
import 'package:tax_relief/app/features/home/widgets/tax_resource_card.dart';
import 'package:tax_relief/app/shared/widgets/custom_bottom_nav.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final TextEditingController _questionController = TextEditingController();
  int _selectedCategoryIndex = 0;
  int _currentNavIndex = 0;

  static const List<String> _resourceCategories = [
    'All',
    'Tax Basic',
    'Tax Planning',
    'Tax Deductions',
    'Tax Filing',
  ];

  static const List<Map<String, String>> _recentActivities = [
    {
      'title': 'Income Tax Calculation',
      'subtitle': "Here's how to calculate your income tax..",
      'timeAgo': '26 minutes',
    },
    {
      'title': 'Income Tax Calculation',
      'subtitle': "Here's how to calculate your income tax..",
      'timeAgo': '26 minutes',
    },
  ];

  static const List<Map<String, String>> _taxResources = [
    {
      'category': 'Tax Basics',
      'title': 'Top Tax Deductions\nYou Should Know',
      'tag': 'Tax Deductions',
      'readTime': '7 min read',
    },
    {
      'category': 'Tax Basics',
      'title': 'Top Tax Deductions\nYou Should Know',
      'tag': 'Tax Deductions',
      'readTime': '7 min read',
    },
  ];

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final horizontalPadding = screenWidth < 360 ? 16.0 : 20.0;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: const AssetImage(AppImages.onboadringBg),
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  colorFilter: ColorFilter.mode(
                    AppColors.background.withValues(alpha: 0.12),
                    BlendMode.lighten,
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primaryLight.withValues(alpha: 0.14),
                      AppColors.transparent,
                      AppColors.backgroundSoft.withValues(alpha: 0.85),
                      AppColors.background,
                    ],
                    stops: const [0.0, 0.2, 0.56, 0.82],
                  ),
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              0,
              horizontalPadding,
              108 + bottomInset,
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  _buildHeader(),
                  const SizedBox(height: 20),
                  FreeTrialCard(onUpgradeTap: () {}),
                  const SizedBox(height: 26),
                  AskQuestionSection(
                    controller: _questionController,
                    onSuggestionTap: (text) {
                      _questionController.text = text;
                    },
                    onSendTap: () {},
                    onMicTap: () {},
                    onAddTap: () {},
                    onMoreTap: () {},
                  ),
                  const SizedBox(height: 28),
                  _buildSectionHeader(title: 'Recent activities', onSeeAll: () {}),
                  const SizedBox(height: 12),
                  for (var i = 0; i < _recentActivities.length; i++) ...[
                    RecentActivityTile(
                      title: _recentActivities[i]['title']!,
                      subtitle: _recentActivities[i]['subtitle']!,
                      timeAgo: _recentActivities[i]['timeAgo']!,
                      onTap: () {},
                    ),
                    if (i != _recentActivities.length - 1)
                      const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 26),
                  _buildSectionHeader(title: 'Tax Resources', onSeeAll: () {}),
                  const SizedBox(height: 12),
                  _buildCategoryChips(),
                  const SizedBox(height: 14),
                  for (var i = 0; i < _taxResources.length; i++) ...[
                    TaxResourceCard(
                      category: _taxResources[i]['category']!,
                      title: _taxResources[i]['title']!,
                      tag: _taxResources[i]['tag']!,
                      readTime: _taxResources[i]['readTime']!,
                      onTap: () {},
                    ),
                    if (i != _taxResources.length - 1)
                      const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: CustomBottomNav(
              currentIndex: _currentNavIndex,
              onTap: (index) {
                setState(() {
                  _currentNavIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.avatarBg,
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.surface.withValues(alpha: 0.9),
              width: 1.5,
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.person_rounded,
              size: 24,
              color: AppColors.primaryDark,
            ),
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back 🙌',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Hey, Shahzaib',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryDeep.withValues(alpha: 0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: AppColors.transparent,
            borderRadius: BorderRadius.circular(24),
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(24),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.notifications_none_rounded,
                      size: 18,
                      color: AppColors.textPrimary,
                    ),
                    SizedBox(width: 6),
                    Text(
                      '3',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required VoidCallback onSeeAll,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            height: 1.2,
          ),
        ),
        InkWell(
          onTap: onSeeAll,
          borderRadius: BorderRadius.circular(12),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            child: Text(
              'See All',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (var i = 0; i < _resourceCategories.length; i++) ...[
            GestureDetector(
              onTap: () {
                setState(() {
                  _selectedCategoryIndex = i;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: _selectedCategoryIndex == i
                      ? AppColors.buttonPrimary
                      : AppColors.surface,
                  borderRadius: BorderRadius.circular(22),
                  border: _selectedCategoryIndex == i
                      ? null
                      : Border.all(color: AppColors.border),
                ),
                child: Text(
                  _resourceCategories[i],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: _selectedCategoryIndex == i
                        ? FontWeight.w600
                        : FontWeight.w500,
                    color: _selectedCategoryIndex == i
                        ? AppColors.textOnDark
                        : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
            if (i != _resourceCategories.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}
