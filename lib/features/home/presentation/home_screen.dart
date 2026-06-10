import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/storage/app_state_providers.dart';
import '../../../core/widgets/glass_card.dart';
import '../../learning/data/legal_data.dart';
import '../../learning/domain/models.dart';
import '../../learning/presentation/module_detail_screen.dart';
import '../../learning/presentation/lesson_reader_screen.dart';
import '../../settings/presentation/settings_screen.dart';
import '../../about/presentation/about_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<String> _categories = ['All', 'Constitutional Law', 'Criminal Law', 'Criminal Procedure', 'Evidence Law'];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;
    final isTablet = AppConstants.isTablet(context);

    // Watchers for State
    final completedLessons = ref.watch(progressProvider);
    final recents = ref.watch(recentsProvider);
    final bookmarks = ref.watch(bookmarksProvider);

    // Filter modules
    final filteredModules = LegalData.modules.where((module) {
      final matchesCategory = _selectedCategory == 'All' || module.category == _selectedCategory;
      final matchesSearch = module.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          module.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          module.lessons.any((l) => l.title.toLowerCase().contains(_searchQuery.toLowerCase()) || l.subtitle.toLowerCase().contains(_searchQuery.toLowerCase()));
      return matchesCategory && matchesSearch;
    }).toList();

    // Calculate Global Progress
    final totalLessons = LegalData.modules.fold<int>(0, (sum, m) => sum + m.lessons.length);
    final globalProgress = totalLessons > 0 ? completedLessons.length / totalLessons : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(
              Icons.balance_rounded,
              color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
            ),
            const SizedBox(width: 10),
            Text(
              'LEGAL SECTIONS',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
            tooltip: 'App Philosophy',
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
            tooltip: 'Settings',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            // Static content requires no sync, just mock delay for feedback
            await Future.delayed(const Duration(milliseconds: 300));
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppConstants.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome and Greeting
                Text(
                  'Welcome, Learner',
                  style: textTheme.displayLarge?.copyWith(
                    fontSize: isTablet ? 36 : 28,
                  ),
                ),
                Text(
                  'Structured, distraction-free legal education.',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: AppConstants.lg),

                // Global Progress Panel
                GlassCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'YOUR LEARNING CURVE',
                              style: textTheme.labelLarge?.copyWith(
                                letterSpacing: 1.2,
                                fontSize: 12,
                                color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${(globalProgress * 100).toInt()}% Course Complete',
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${completedLessons.length} of $totalLessons lessons mastered • ${bookmarks.length} Bookmarks saved',
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Circular indicator
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 60,
                            height: 60,
                            child: CircularProgressIndicator(
                              value: globalProgress,
                              strokeWidth: 6,
                              backgroundColor: isDark ? AppColors.deepSlate : AppColors.softClay,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                              ),
                            ),
                          ),
                          Text(
                            '${(globalProgress * 100).toInt()}%',
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(height: AppConstants.lg),

                // Search Bar
                TextField(
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search modules, sections, topics...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: isDark ? AppColors.midnightSurface : AppColors.parchmentSurface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: isDark ? AppColors.deepSlate : AppColors.softClay,
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: isDark ? AppColors.deepSlate : AppColors.softClay,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.md),

                // Category Chips
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      final isSelected = _selectedCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(cat),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _selectedCategory = cat;
                            });
                          },
                          selectedColor: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                          labelStyle: TextStyle(
                            color: isSelected 
                                ? (isDark ? Colors.black : Colors.white) 
                                : (isDark ? Colors.white70 : AppColors.charcoalText),
                          ),
                          backgroundColor: isDark ? AppColors.midnightSurface : AppColors.parchmentSurface,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppConstants.lg),

                // Recently Viewed Section
                if (recents.isNotEmpty) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Continue Learning',
                        style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      TextButton(
                        onPressed: () {
                          ref.read(recentsProvider.notifier).clearRecents();
                        },
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.sm),
                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: recents.length,
                      itemBuilder: (context, index) {
                        final lessonId = recents[index];
                        // Find matching lesson in static data
                        LegalLesson? matchingLesson;
                        LegalModule? parentModule;
                        for (final m in LegalData.modules) {
                          for (final l in m.lessons) {
                            if (l.id == lessonId) {
                              matchingLesson = l;
                              parentModule = m;
                              break;
                            }
                          }
                          if (matchingLesson != null) break;
                        }

                        if (matchingLesson == null) return const SizedBox.shrink();

                        return Container(
                          width: size.width * 0.7,
                          margin: const EdgeInsets.only(right: 12),
                          child: GlassCard(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => LessonReaderScreen(
                                    lesson: matchingLesson!,
                                    module: parentModule!,
                                  ),
                                ),
                              );
                            },
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  parentModule!.category.toUpperCase(),
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  matchingLesson.title,
                                  style: textTheme.titleLarge?.copyWith(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  matchingLesson.subtitle,
                                  style: textTheme.bodyMedium?.copyWith(fontSize: 12),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppConstants.lg),
                ],

                // Module Path Title
                Text(
                  'Structured Syllabus',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppConstants.sm),

                // Empty state if no modules match filters
                if (filteredModules.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 48,
                            color: isDark ? Colors.white30 : Colors.black26,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No matching courses found',
                            style: textTheme.bodyLarge,
                          ),
                          Text(
                            'Try modifying your search or category filters.',
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),

                // Grid or List for Learning Paths
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredModules.length,
                  itemBuilder: (context, index) {
                    final module = filteredModules[index];
                    final moduleLessons = module.lessons.map((l) => l.id).toList();
                    final progress = ref.watch(progressProvider.notifier).getModuleProgress(moduleLessons);

                    final difficultyLabel = module.difficulty.name.toUpperCase();
                    final difficultyColor = module.difficulty == ModuleDifficulty.beginner
                        ? AppColors.correctGreen
                        : module.difficulty == ModuleDifficulty.intermediate
                            ? AppColors.warningOrange
                            : AppColors.errorRed;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: GlassCard(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => ModuleDetailScreen(module: module),
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: difficultyColor.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: difficultyColor, width: 0.8),
                                  ),
                                  child: Text(
                                    difficultyLabel,
                                    style: textTheme.bodyMedium?.copyWith(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: difficultyColor,
                                    ),
                                  ),
                                ),
                                Text(
                                  module.category,
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? Colors.white60 : Colors.black45,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              module.title,
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              module.description,
                              style: textTheme.bodyMedium,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 16),
                            // Progress bar
                            Row(
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: LinearProgressIndicator(
                                      value: progress,
                                      minHeight: 5,
                                      backgroundColor: isDark ? AppColors.deepSlate : AppColors.softClay,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  '${(progress * 100).toInt()}% Done',
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
