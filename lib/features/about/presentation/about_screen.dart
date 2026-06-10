import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_card.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('App Philosophy'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              // Logo/Branding
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark ? AppColors.midnightSurface : AppColors.parchmentSurface,
                  border: Border.all(
                    color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  Icons.gavel_rounded,
                  size: 38,
                  color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'LEGAL SECTIONS',
                style: textTheme.displayLarge?.copyWith(fontSize: 24, letterSpacing: 2),
              ),
              Text(
                'Version 1.0.0',
                style: textTheme.bodyMedium?.copyWith(fontSize: 12),
              ),
              const SizedBox(height: 32),

              // Philosophy Section
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Distraction-Free Environment',
                      style: textTheme.titleLarge?.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Learning the law requires deep focus. That\'s why we designed this platform to be completely off-grid. There are no social feeds, notification banners, or cloud interruptions. It is a premium digital volume of law books tailored for rapid reference and deep study.',
                      style: textTheme.bodyLarge?.copyWith(fontSize: 14, height: 1.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Methodology Section
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Practical Legal Syllabus',
                      style: textTheme.titleLarge?.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Rote memorization of section numbers is not enough to succeed in courts or examinations. Our pedagogical approach links sections (such as comparing legacy IPC/CrPC with new BNS/BNSS codes) to real-world scenarios, legal draft templates, and decision logic.',
                      style: textTheme.bodyLarge?.copyWith(fontSize: 14, height: 1.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Sovereignty Section
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Offline Data Sovereignty',
                      style: textTheme.titleLarge?.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your research is your own. We do not track what you read, what files you copy, or your quiz performance. Your profile, bookmark data, and progress reside entirely in your device\'s local storage chips.',
                      style: textTheme.bodyLarge?.copyWith(fontSize: 14, height: 1.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              
              Text(
                'Built for law students, advocates, and civil services aspirants.',
                style: textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
