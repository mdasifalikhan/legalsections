import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/storage/app_state_providers.dart';
import '../../../core/widgets/glass_card.dart';
import '../domain/models.dart';
import 'lesson_reader_screen.dart';
import '../../practice/presentation/quiz_screen.dart';

class ModuleDetailScreen extends ConsumerWidget {
  final LegalModule module;

  const ModuleDetailScreen({
    super.key,
    required this.module,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    final completedLessons = ref.watch(progressProvider);
    final quizScores = ref.watch(quizScoresProvider);

    final lessonIds = module.lessons.map((l) => l.id).toList();
    final progress = ref.watch(progressProvider.notifier).getModuleProgress(lessonIds);
    final quizScore = quizScores[module.quiz.id];

    final difficultyColor = module.difficulty == ModuleDifficulty.beginner
        ? AppColors.correctGreen
        : module.difficulty == ModuleDifficulty.intermediate
            ? AppColors.warningOrange
            : AppColors.errorRed;

    return Scaffold(
      appBar: AppBar(
        title: Text(module.category),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Top Module Header Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.md, vertical: AppConstants.sm),
              child: GlassCard(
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
                            module.difficulty.name.toUpperCase(),
                            style: textTheme.bodyMedium?.copyWith(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: difficultyColor,
                            ),
                          ),
                        ),
                        Text(
                          '${module.lessons.length} Lessons',
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      module.title,
                      style: textTheme.displayLarge?.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      module.description,
                      style: textTheme.bodyLarge?.copyWith(
                        fontSize: 14,
                        color: isDark ? Colors.white60 : AppColors.charcoalText.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 6,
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
            ),

            // Middle: Scrollable Lessons List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(AppConstants.md),
                itemCount: module.lessons.length,
                itemBuilder: (context, index) {
                  final lesson = module.lessons[index];
                  final isCompleted = completedLessons.contains(lesson.id);

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: GlassCard(
                      onTap: () {
                        // Track recents
                        ref.read(recentsProvider.notifier).addRecent(lesson.id);
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => LessonReaderScreen(
                              lesson: lesson,
                              module: module,
                            ),
                          ),
                        );
                      },
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // Index Circle
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isCompleted
                                  ? AppColors.correctGreen.withOpacity(0.15)
                                  : (isDark ? AppColors.deepSlate : AppColors.softClay),
                              border: Border.all(
                                color: isCompleted
                                    ? AppColors.correctGreen
                                    : (isDark ? Colors.white24 : Colors.black12),
                              ),
                            ),
                            child: Center(
                              child: isCompleted
                                  ? const Icon(Icons.check, color: AppColors.correctGreen, size: 18)
                                  : Text(
                                      '${index + 1}',
                                      style: textTheme.labelLarge?.copyWith(
                                        color: isDark ? Colors.white70 : AppColors.charcoalText,
                                      ),
                                    ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          
                          // Lesson Title & Subtitle
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  lesson.title,
                                  style: textTheme.titleLarge?.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  lesson.subtitle,
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontSize: 12,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          
                          // Navigation indicator
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 14,
                            color: isDark ? Colors.white38 : Colors.black38,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bottom: Quiz Action Bar
            Padding(
              padding: const EdgeInsets.all(AppConstants.md),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                    foregroundColor: isDark ? Colors.black : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => QuizScreen(
                          quiz: module.quiz,
                        ),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        quizScore != null ? Icons.assignment_turned_in : Icons.assignment_outlined,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        quizScore != null 
                            ? 'Retake Module Quiz (Best Score: $quizScore/${module.quiz.questions.length})' 
                            : 'Test Your Knowledge: Take Module Quiz',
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
}
