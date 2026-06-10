import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/storage/app_state_providers.dart';
import '../../../core/widgets/glass_card.dart';
import '../../learning/domain/models.dart';

class QuizScreen extends ConsumerStatefulWidget {
  final LegalQuiz quiz;

  const QuizScreen({
    super.key,
    required this.quiz,
  });

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  int _currentQuestionIndex = 0;
  int? _selectedOptionIndex;
  bool _isAnswered = false;
  int _correctAnswersCount = 0;

  void _selectOption(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedOptionIndex = index;
      _isAnswered = true;
      if (index == widget.quiz.questions[_currentQuestionIndex].correctOptionIndex) {
        _correctAnswersCount++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < widget.quiz.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedOptionIndex = null;
        _isAnswered = false;
      });
    } else {
      // Quiz Finished! Save score
      ref.read(quizScoresProvider.notifier).saveScore(widget.quiz.id, _correctAnswersCount);
      _showResultsDialog();
    }
  }

  void _showResultsDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;
    final totalQuestions = widget.quiz.questions.length;
    final percentage = totalQuestions > 0 ? (_correctAnswersCount / totalQuestions) * 100 : 0;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.midnightSurface : AppColors.parchmentSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: isDark ? AppColors.deepSlate : AppColors.softClay,
            ),
          ),
          title: Center(
            child: Text(
              percentage >= 70 ? 'Mastery Achieved!' : 'Quiz Completed',
              style: textTheme.headlineMedium?.copyWith(
                color: percentage >= 70 ? AppColors.correctGreen : AppColors.warningOrange,
              ),
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Icon(
                percentage >= 70 ? Icons.emoji_events_outlined : Icons.menu_book_outlined,
                size: 72,
                color: percentage >= 70 ? AppColors.brassAccent : AppColors.primaryBronze,
              ),
              const SizedBox(height: 16),
              Text(
                'You scored $_correctAnswersCount out of $totalQuestions',
                style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                percentage >= 70 
                    ? 'Superb! You have demonstrated a solid understanding of these legal provisions.'
                    : 'Review the module lessons again to strengthen your grasp of the sections.',
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge,
              ),
            ],
          ),
          actions: [
            Center(
              child: SizedBox(
                width: 140,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                    foregroundColor: isDark ? Colors.black : Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop(); // Dismiss Dialog
                    Navigator.of(context).pop(); // Back to Module Detail
                  },
                  child: const Text('Continue'),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    final currentQuestion = widget.quiz.questions[_currentQuestionIndex];
    final totalQuestions = widget.quiz.questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.quiz.title),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            // Confirm quit
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Quit Quiz?'),
                content: const Text('Your current progress in this quiz will be lost.'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Dismiss Dialog
                      Navigator.of(context).pop(); // Go Back
                    },
                    child: const Text('Quit'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress indicator bar
              LinearProgressIndicator(
                value: (_currentQuestionIndex + 1) / totalQuestions,
                backgroundColor: isDark ? AppColors.deepSlate : AppColors.softClay,
                valueColor: AlwaysStoppedAnimation<Color>(
                  isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                ),
              ),
              const SizedBox(height: 16),
              
              // Question Count
              Text(
                'QUESTION ${_currentQuestionIndex + 1} OF $totalQuestions',
                style: textTheme.labelLarge?.copyWith(
                  letterSpacing: 1.2,
                  fontSize: 12,
                  color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                ),
              ),
              const SizedBox(height: 12),
              
              // Question Card
              GlassCard(
                child: Text(
                  currentQuestion.questionText,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              
              // Options List
              Expanded(
                child: ListView.builder(
                  itemCount: currentQuestion.options.length,
                  itemBuilder: (context, index) {
                    final option = currentQuestion.options[index];
                    final isSelected = _selectedOptionIndex == index;
                    final isCorrectOption = index == currentQuestion.correctOptionIndex;

                    Color? optionBg;
                    Color? optionBorder;
                    IconData? optionIcon;

                    if (_isAnswered) {
                      if (isCorrectOption) {
                        optionBg = AppColors.correctGreen.withOpacity(0.15);
                        optionBorder = AppColors.correctGreen;
                        optionIcon = Icons.check_circle_outline;
                      } else if (isSelected) {
                        optionBg = AppColors.errorRed.withOpacity(0.15);
                        optionBorder = AppColors.errorRed;
                        optionIcon = Icons.cancel_outlined;
                      }
                    }

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: GlassCard(
                        onTap: () => _selectOption(index),
                        customBgColor: optionBg,
                        borderColor: optionBorder,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                option,
                                style: textTheme.bodyLarge?.copyWith(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                            ),
                            if (optionIcon != null)
                              Icon(
                                optionIcon,
                                color: isCorrectOption ? AppColors.correctGreen : AppColors.errorRed,
                                size: 20,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              
              // Explanation and Action Button
              if (_isAnswered) ...[
                GlassCard(
                  customBgColor: isDark ? AppColors.deepSlate.withOpacity(0.3) : AppColors.softClay.withOpacity(0.3),
                  borderColor: isDark ? AppColors.deepSlate : AppColors.softClay,
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'EXPLANATION',
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        currentQuestion.explanation,
                        style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                      foregroundColor: isDark ? Colors.black : Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _nextQuestion,
                    child: Text(
                      _currentQuestionIndex == totalQuestions - 1 ? 'Finish Quiz' : 'Next Question',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
