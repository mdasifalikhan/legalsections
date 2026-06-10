import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/storage/app_state_providers.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/legal_code_viewer.dart';
import '../domain/models.dart';

class LessonReaderScreen extends ConsumerWidget {
  final LegalLesson lesson;
  final LegalModule module;

  const LessonReaderScreen({
    super.key,
    required this.lesson,
    required this.module,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    // Track states
    final bookmarks = ref.watch(bookmarksProvider);
    final completedLessons = ref.watch(progressProvider);

    final isBookmarked = bookmarks.contains(lesson.id);
    final isCompleted = completedLessons.contains(lesson.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(module.title),
        actions: [
          IconButton(
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: isBookmarked 
                  ? (isDark ? AppColors.brassAccent : AppColors.primaryBronze) 
                  : null,
            ),
            onPressed: () {
              ref.read(bookmarksProvider.notifier).toggleBookmark(lesson.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isBookmarked 
                        ? 'Removed from bookmarks.' 
                        : 'Lesson saved to bookmarks.',
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            tooltip: 'Bookmark Lesson',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Reading Progress Indicator (Small bar at top of screen)
            Container(
              height: 2,
              width: double.infinity,
              color: isDark ? AppColors.deepSlate : AppColors.softClay,
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: isCompleted ? 1.0 : 0.4,
                  child: Container(
                    color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                  ),
                ),
              ),
            ),
            
            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppConstants.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title Header
                    Text(
                      lesson.title,
                      style: textTheme.displayLarge?.copyWith(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      lesson.subtitle,
                      style: textTheme.bodyLarge?.copyWith(
                        color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Divider(height: 32),

                    // Introduction
                    _buildSectionHeader(context, '1. Introduction', Icons.info_outline),
                    const SizedBox(height: 8),
                    Text(
                      lesson.introduction,
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 24),

                    // Core Concepts (Collapsible)
                    _buildSectionHeader(context, '2. Core Concepts', Icons.account_tree_outlined),
                    const SizedBox(height: 8),
                    ...lesson.coreConcepts.map((concept) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isDark ? AppColors.deepSlate : AppColors.softClay,
                            width: 1,
                          ),
                        ),
                        child: Theme(
                          data: Theme.of(context).copyWith(
                            dividerColor: Colors.transparent,
                          ),
                          child: ExpansionTile(
                            iconColor: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                            title: Text(
                              concept.conceptName,
                              style: textTheme.titleLarge?.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: concept.subSectionCode != null
                                ? Text(
                                    concept.subSectionCode!,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  )
                                : null,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
                                child: Text(
                                  concept.explanation,
                                  style: textTheme.bodyLarge,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 16),

                    // Practical Explanation
                    _buildSectionHeader(context, '3. Practical Application', Icons.gavel_outlined),
                    const SizedBox(height: 8),
                    Text(
                      lesson.practicalExplanation,
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 24),

                    // Scenario Examples
                    _buildSectionHeader(context, '4. Real-World Scenarios', Icons.menu_book_outlined),
                    const SizedBox(height: 8),
                    ...lesson.examples.map((ex) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        child: GlassCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.help_outline, color: AppColors.warningOrange, size: 20),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Scenario',
                                    style: textTheme.titleLarge?.copyWith(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(ex.scenario, style: textTheme.bodyLarge),
                              const Divider(height: 20),
                              Row(
                                children: [
                                  const Icon(Icons.verified_outlined, color: AppColors.correctGreen, size: 20),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Legal Outcome',
                                    style: textTheme.titleLarge?.copyWith(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.correctGreen,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                ex.legalOutcome,
                                style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                ex.legalExplanation,
                                style: textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 16),

                    // Real-World Usage
                    _buildSectionHeader(context, '5. Courtroom Practice', Icons.work_outline),
                    const SizedBox(height: 8),
                    Text(
                      lesson.realWorldUsage,
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 24),

                    // Code / Draft Snippet
                    if (lesson.draftTemplate != null && lesson.draftTitle != null) ...[
                      _buildSectionHeader(context, '6. Practical Draft Template', Icons.description_outlined),
                      const SizedBox(height: 4),
                      LegalCodeViewer(
                        content: lesson.draftTemplate!,
                        title: lesson.draftTitle!,
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Best Practices & Common Mistakes (Parallel Card View)
                    _buildSectionHeader(context, '7. Guidelines & Warnings', Icons.warning_amber_outlined),
                    const SizedBox(height: 12),
                    Text(
                      'Best Practices',
                      style: textTheme.titleLarge?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.correctGreen,
                      ),
                    ),
                    const SizedBox(height: 6),
                    ...lesson.bestPractices.map((bp) => Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.check_circle_outline, color: AppColors.correctGreen, size: 18),
                              const SizedBox(width: 8),
                              Expanded(child: Text(bp, style: textTheme.bodyLarge)),
                            ],
                          ),
                        )),
                    const SizedBox(height: 16),
                    Text(
                      'Common Pitfalls & Mistakes',
                      style: textTheme.titleLarge?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.errorRed,
                      ),
                    ),
                    const SizedBox(height: 6),
                    ...lesson.commonMistakes.map((cm) => Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.cancel_outlined, color: AppColors.errorRed, size: 18),
                              const SizedBox(width: 8),
                              Expanded(child: Text(cm, style: textTheme.bodyLarge)),
                            ],
                          ),
                        )),
                    const SizedBox(height: 24),

                    // Summary
                    _buildSectionHeader(context, '8. Summary', Icons.summarize_outlined),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark 
                            ? AppColors.midnightSurface 
                            : AppColors.parchmentSurface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark ? AppColors.deepSlate : AppColors.softClay,
                        ),
                      ),
                      child: Text(
                        lesson.summary,
                        style: textTheme.bodyLarge?.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // Bottom Mark Complete Bar
            Padding(
              padding: const EdgeInsets.all(AppConstants.md),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isCompleted 
                        ? AppColors.correctGreen 
                        : (isDark ? AppColors.brassAccent : AppColors.primaryBronze),
                    foregroundColor: isCompleted 
                        ? Colors.white 
                        : (isDark ? Colors.black : Colors.white),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    ref.read(progressProvider.notifier).completeLesson(lesson.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Lesson marked as mastered! Progress updated.'),
                        backgroundColor: AppColors.correctGreen,
                        action: SnackBarAction(
                          label: 'OK',
                          textColor: Colors.white,
                          onPressed: () {},
                        ),
                      ),
                    );
                    Navigator.of(context).pop(); // Go back to detail
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isCompleted ? Icons.check_circle : Icons.offline_pin_outlined,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        isCompleted ? 'Lesson Mastered' : 'Mark Lesson as Complete',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, IconData icon) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
        ),
        const SizedBox(width: 8),
        Text(
          title.toUpperCase(),
          style: textTheme.titleLarge?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: isDark ? Colors.white : AppColors.charcoalText,
          ),
        ),
      ],
    );
  }
}
