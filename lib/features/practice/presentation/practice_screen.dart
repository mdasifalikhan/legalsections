import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/storage/app_state_providers.dart';
import '../../../core/widgets/glass_card.dart';
import '../../learning/data/legal_data.dart';
import '../../learning/domain/models.dart';
import 'quiz_screen.dart';

class PracticeScreen extends ConsumerWidget {
  const PracticeScreen({super.key});

  void _startRandomQuiz(BuildContext context, WidgetRef ref) {
    // Collect all questions from all modules
    final allQuestions = LegalData.modules.fold<List<QuizQuestion>>(
      [],
      (list, m) => list..addAll(m.quiz.questions),
    );

    if (allQuestions.isEmpty) return;

    // Shuffle and pick up to 5 questions
    final random = Random();
    final List<QuizQuestion> selected = [];
    final tempQuestions = List<QuizQuestion>.from(allQuestions)..shuffle(random);
    
    final count = min(5, tempQuestions.length);
    for (int i = 0; i < count; i++) {
      selected.add(tempQuestions[i]);
    }

    final randomQuiz = LegalQuiz(
      id: 'random_quiz',
      title: 'Daily Legal Challenge',
      questions: selected,
    );

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => QuizScreen(quiz: randomQuiz),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;
    final quizScores = ref.watch(quizScoresProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Practice Arena'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header description
              Text(
                'Interactive Practice',
                style: textTheme.displayLarge?.copyWith(fontSize: 26),
              ),
              const SizedBox(height: 4),
              Text(
                'Consolidate your reading with section-based quizzes and custom exercises.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),

              // Random Challenge Card (Premium feature)
              GlassCard(
                customBgColor: isDark 
                    ? AppColors.deepSlate.withOpacity(0.4) 
                    : AppColors.parchmentSurface,
                borderColor: isDark ? AppColors.brassAccent.withOpacity(0.3) : AppColors.primaryBronze.withOpacity(0.3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.bolt_rounded,
                          color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Daily Legal Challenge',
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Test yourself with 5 random questions compiled across all branches of law. Perfect for quick retrieval practice.',
                      style: textTheme.bodyLarge?.copyWith(fontSize: 14),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                          foregroundColor: isDark ? Colors.black : Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () => _startRandomQuiz(context, ref),
                        child: const Text(
                          'Start Fast Challenge',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Module Quizzes Section
              Text(
                'Module-wise Quizzes',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: LegalData.modules.length,
                itemBuilder: (context, index) {
                  final module = LegalData.modules[index];
                  final bestScore = quizScores[module.quiz.id];
                  final totalQ = module.quiz.questions.length;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: GlassCard(
                      child: Row(
                        children: [
                          // Graphic Icon representing quiz
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isDark ? AppColors.deepSlate : AppColors.softClay.withOpacity(0.5),
                            ),
                            child: Icon(
                              Icons.assignment_outlined,
                              color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                            ),
                          ),
                          const SizedBox(width: 16),

                          // Text Content
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  module.quiz.title,
                                  style: textTheme.titleLarge?.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '$totalQ Questions • ${module.category}',
                                  style: textTheme.bodyMedium?.copyWith(fontSize: 12),
                                ),
                                const SizedBox(height: 6),
                                if (bestScore != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.correctGreen.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(color: AppColors.correctGreen, width: 0.5),
                                    ),
                                    child: Text(
                                      'Best Score: $bestScore / $totalQ',
                                      style: textTheme.bodyMedium?.copyWith(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.correctGreen,
                                      ),
                                    ),
                                  )
                                else
                                  Text(
                                    'Not attempted yet',
                                    style: textTheme.bodyMedium?.copyWith(
                                      fontSize: 11,
                                      color: isDark ? Colors.white38 : Colors.black38,
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          // Play/Start Button
                          IconButton(
                            icon: Icon(
                              bestScore != null ? Icons.replay : Icons.play_arrow_rounded,
                              color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                              size: 28,
                            ),
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => QuizScreen(quiz: module.quiz),
                                ),
                              );
                            },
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
    );
  }
}
