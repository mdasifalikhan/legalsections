import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_card.dart';
import '../../learning/data/legal_data.dart';
import '../../learning/domain/models.dart';

class InterviewPrepScreen extends StatefulWidget {
  const InterviewPrepScreen({super.key});

  @override
  State<InterviewPrepScreen> createState() => _InterviewPrepScreenState();
}

class _InterviewPrepScreenState extends State<InterviewPrepScreen> {
  String _selectedDifficulty = 'All';
  String _selectedCategory = 'All';
  
  // Set to track expanded question IDs
  final Set<String> _expandedQuestionIds = {};

  final List<String> _difficulties = ['All', 'Beginner', 'Intermediate', 'Advanced'];
  final List<String> _categories = ['All', 'Constitutional Law', 'Criminal Law', 'Criminal Procedure', 'Evidence Law'];

  void _toggleAnswer(String id) {
    setState(() {
      if (_expandedQuestionIds.contains(id)) {
        _expandedQuestionIds.remove(id);
      } else {
        _expandedQuestionIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    // Filtered Interview Questions
    final filteredQuestions = LegalData.interviewQuestions.where((iq) {
      final matchesDiff = _selectedDifficulty == 'All' || 
          iq.level.name.toLowerCase() == _selectedDifficulty.toLowerCase();
      final matchesCat = _selectedCategory == 'All' || 
          iq.category.toLowerCase() == _selectedCategory.toLowerCase();
      return matchesDiff && matchesCat;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Interview Prep'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Top Filters Panel
            Container(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.md, vertical: AppConstants.sm),
              color: isDark ? Colors.transparent : AppColors.parchmentSurface.withOpacity(0.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Interview Q&A Prep',
                    style: textTheme.displayLarge?.copyWith(fontSize: 24),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Review essential comparative law concepts and examination scenarios.',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  
                  // Difficulty Filter Row
                  Row(
                    children: [
                      Text(
                        'Level:',
                        style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 38,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _difficulties.length,
                            itemBuilder: (context, index) {
                              final diff = _difficulties[index];
                              final isSelected = _selectedDifficulty == diff;
                              return Padding(
                                padding: const EdgeInsets.only(right: 6.0),
                                child: ChoiceChip(
                                  label: Text(diff, style: const TextStyle(fontSize: 12)),
                                  selected: isSelected,
                                  onSelected: (selected) {
                                    setState(() {
                                      _selectedDifficulty = diff;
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
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Category Filter Row
                  Row(
                    children: [
                      Text(
                        'Field:',
                        style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 38,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _categories.length,
                            itemBuilder: (context, index) {
                              final cat = _categories[index];
                              final isSelected = _selectedCategory == cat;
                              return Padding(
                                padding: const EdgeInsets.only(right: 6.0),
                                child: ChoiceChip(
                                  label: Text(cat, style: const TextStyle(fontSize: 12)),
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
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // Scrollable List of Questions
            Expanded(
              child: filteredQuestions.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.question_mark_rounded,
                            size: 44,
                            color: isDark ? Colors.white30 : Colors.black26,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No questions match the filters.',
                            style: textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(AppConstants.md),
                      itemCount: filteredQuestions.length,
                      itemBuilder: (context, index) {
                        final iq = filteredQuestions[index];
                        final isExpanded = _expandedQuestionIds.contains(iq.id);

                        final levelColor = iq.level == ModuleDifficulty.beginner
                            ? AppColors.correctGreen
                            : iq.level == ModuleDifficulty.intermediate
                                ? AppColors.warningOrange
                                : AppColors.errorRed;

                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          child: GlassCard(
                            onTap: () => _toggleAnswer(iq.id),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Question Header (Metadata badges)
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: levelColor.withOpacity(0.12),
                                        borderRadius: BorderRadius.circular(4),
                                        border: Border.all(color: levelColor, width: 0.5),
                                      ),
                                      child: Text(
                                        iq.level.name.toUpperCase(),
                                        style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                          color: levelColor,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      iq.category,
                                      style: textTheme.bodyMedium?.copyWith(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: isDark ? Colors.white60 : Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                
                                // Question Text
                                Text(
                                  iq.question,
                                  style: textTheme.titleLarge?.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 12),

                                // Toggle Action Bar
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      isExpanded ? 'Hide Explanation' : 'Tap to Reveal Answer',
                                      style: textTheme.bodyMedium?.copyWith(
                                        fontSize: 12,
                                        color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Icon(
                                      isExpanded 
                                          ? Icons.keyboard_arrow_up_rounded 
                                          : Icons.keyboard_arrow_down_rounded,
                                      size: 20,
                                      color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                                    ),
                                  ],
                                ),

                                // Expanded Answer Area
                                if (isExpanded) ...[
                                  const Divider(height: 16),
                                  Text(
                                    iq.answer,
                                    style: textTheme.bodyLarge?.copyWith(
                                      fontSize: 14.5,
                                      height: 1.6,
                                      color: isDark ? Colors.white70 : AppColors.charcoalText,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
