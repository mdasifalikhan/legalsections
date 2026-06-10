import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/legal_code_viewer.dart';
import '../../learning/data/legal_data.dart';
import '../../learning/domain/models.dart';

class ProjectShowcaseScreen extends StatefulWidget {
  const ProjectShowcaseScreen({super.key});

  @override
  State<ProjectShowcaseScreen> createState() => _ProjectShowcaseScreenState();
}

class _ProjectShowcaseScreenState extends State<ProjectShowcaseScreen> {
  ProjectShowcase? _selectedProject;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    if (_selectedProject != null) {
      return _buildProjectDetailView(_selectedProject!);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Project Workshop'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Build Real Projects',
                style: textTheme.displayLarge?.copyWith(fontSize: 26),
              ),
              const SizedBox(height: 4),
              Text(
                'Apply theoretical legal codes into functional legal drafts and procedural workflows.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),

              // Projects List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: LegalData.projectShowcases.length,
                itemBuilder: (context, index) {
                  final project = LegalData.projectShowcases[index];
                  
                  final difficultyColor = project.difficulty == ModuleDifficulty.beginner
                      ? AppColors.correctGreen
                      : project.difficulty == ModuleDifficulty.intermediate
                          ? AppColors.warningOrange
                          : AppColors.errorRed;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: GlassCard(
                      onTap: () {
                        setState(() {
                          _selectedProject = project;
                        });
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
                                  project.difficulty.name.toUpperCase(),
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: difficultyColor,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.access_time, size: 14, color: Colors.white60),
                                  const SizedBox(width: 4),
                                  Text(
                                    project.timeEstimate,
                                    style: textTheme.bodyMedium?.copyWith(fontSize: 12),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            project.title,
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            project.description,
                            style: textTheme.bodyMedium,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'View Blueprint Steps',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 18,
                                color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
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
    );
  }

  Widget _buildProjectDetailView(ProjectShowcase project) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    final difficultyColor = project.difficulty == ModuleDifficulty.beginner
        ? AppColors.correctGreen
        : project.difficulty == ModuleDifficulty.intermediate
            ? AppColors.warningOrange
            : project.difficulty == ModuleDifficulty.advanced
                ? AppColors.errorRed
                : AppColors.infoBlue;

    return Scaffold(
      appBar: AppBar(
        title: Text(project.title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            setState(() {
              _selectedProject = null;
            });
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Project Summary Box
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: difficultyColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: difficultyColor, width: 0.8),
                    ),
                    child: Text(
                      project.difficulty.name.toUpperCase(),
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: difficultyColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.access_time, size: 16, color: Colors.white54),
                  const SizedBox(width: 4),
                  Text(
                    'Time: ${project.timeEstimate}',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                project.description,
                style: textTheme.bodyLarge,
              ),
              const Divider(height: 32),

              // Legal Architecture/Logic Section
              Row(
                children: [
                  Icon(
                    Icons.account_tree_outlined,
                    color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'LEGAL ARCHITECTURE',
                    style: textTheme.labelLarge?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                project.architectureExplanation,
                style: textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),

              // Flow Steps (Chronological Blueprint)
              Row(
                children: [
                  Icon(
                    Icons.rule_folder_outlined,
                    color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'PROCEDURAL TIMELINE & FLOW',
                    style: textTheme.labelLarge?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              
              // Timeline builder
              ...List.generate(project.legalFlowSteps.length, (index) {
                final step = project.legalFlowSteps[index];
                final isLast = index == project.legalFlowSteps.length - 1;

                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Line and Dot
                      Column(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isDark ? AppColors.deepSlate : AppColors.softClay,
                              border: Border.all(
                                color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                                width: 1.5,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '${index + 1}',
                                style: textTheme.bodyMedium?.copyWith(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                                ),
                              ),
                            ),
                          ),
                          if (!isLast)
                            Expanded(
                              child: Container(
                                width: 2,
                                color: isDark ? AppColors.deepSlate : AppColors.softClay,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      // Text details
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                step,
                                style: textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 16),

              // Draft template if available
              if (project.documentTemplate != null && project.documentTitle != null) ...[
                Row(
                  children: [
                    Icon(
                      Icons.article_outlined,
                      color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'OFFICIAL TEMPLATE BLUEPRINT',
                      style: textTheme.labelLarge?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                LegalCodeViewer(
                  content: project.documentTemplate!,
                  title: project.documentTitle!,
                ),
              ],
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
