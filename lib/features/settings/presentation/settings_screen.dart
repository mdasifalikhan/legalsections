import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/storage/app_state_providers.dart';
import '../../../core/widgets/glass_card.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  void _showResetConfirmDialog(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.midnightSurface : AppColors.parchmentSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: isDark ? AppColors.deepSlate : AppColors.softClay),
          ),
          title: const Text('Reset All Progress?'),
          content: const Text(
            'This will permanently delete all your bookmarks, lesson completion history, and quiz scores. This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                // Execute Wipe
                await ref.read(wipeAppStateProvider)();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('All local app data has been reset.'),
                      backgroundColor: AppColors.errorRed,
                    ),
                  );
                }
              },
              child: const Text(
                'Reset Everything',
                style: TextStyle(color: AppColors.errorRed, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showPrivacyPolicyDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDark ? AppColors.midnightSurface : AppColors.parchmentSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: isDark ? AppColors.deepSlate : AppColors.softClay),
          ),
          title: Row(
            children: [
              Icon(
                Icons.security_rounded,
                color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
              ),
              const SizedBox(width: 10),
              const Text('Privacy Policy'),
            ],
          ),
          content: SizedBox(
            width: double.maxFinite,
            height: MediaQuery.of(context).size.height * 0.6,
            child: Scrollbar(
              thumbVisibility: true,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(right: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Last Updated: June 2026',
                      style: textTheme.bodySmall?.copyWith(
                        color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Your privacy is of paramount importance to us. This Privacy Policy outlines the design principles and data practices of the Legal Sections mobile application.',
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    _buildPolicySection(
                      context,
                      '1. Data Collection & Processing',
                      'Legal Sections is built with a strict offline-first design philosophy:\n\n'
                      '• No Personal Information: We do not require, collect, or store any personal identifiers (such as names, email addresses, phone numbers, or account registrations). You can use the entire app without creating an account.\n\n'
                      '• No Telemetry or Analytics: We do not run any third-party telemetry, usage trackers, crash reporters, or user behavior trackers.\n\n'
                      '• No Advertisements: The application does not integrate any ad networks or profiling tools.',
                    ),
                    const SizedBox(height: 16),
                    _buildPolicySection(
                      context,
                      '2. Local Device Storage',
                      'All data generated during your usage of the app remains exclusively on your own physical device. This includes:\n'
                      '• Your reading progress and completed lessons.\n'
                      '• Your quiz scores, histories, and metrics.\n'
                      '• Your bookmarked articles, sections, and notes.\n\n'
                      'This data is stored using local sandbox key-value systems (like SharedPreferences on Android and NSUserDefaults on iOS). It is never sent to any external server or shared with any third party.',
                    ),
                    const SizedBox(height: 16),
                    _buildPolicySection(
                      context,
                      '3. Data Deletion',
                      'Since all data is stored on your device, you are in complete control of your data. You can delete all your progress, bookmarks, and local cache at any time by:\n'
                      '• Using the "Reset Progress & Cache" option in the app settings screen.\n'
                      '• Clearing the app storage/cache through your mobile OS application settings.\n'
                      '• Uninstalling the application from your device, which automatically purges all sandboxed data.',
                    ),
                    const SizedBox(height: 16),
                    _buildPolicySection(
                      context,
                      '4. Changes to This Policy',
                      'We may update our Privacy Policy from time to time. However, because our app is entirely local, any changes to this policy will not change the fact that we do not collect or transmit your personal data.',
                    ),
                    const SizedBox(height: 16),
                    _buildPolicySection(
                      context,
                      '5. Contact Us',
                      'If you have any questions or feedback regarding our privacy practices, please feel free to reach out via our repository contact points or developer channels.',
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPolicySection(BuildContext context, String title, String body) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 6),
        Text(
          body,
          style: textTheme.bodyMedium?.copyWith(fontSize: 13, height: 1.4),
        ),
      ],
    );
  }

  void _showFeaturePlaceholder(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title is disabled in this offline build.'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;
    final activeThemeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Theme Configuration
              Text(
                'Appearance',
                style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              GlassCard(
                child: Column(
                  children: [
                    RadioListTile<ThemeMode>(
                      title: const Text('System Default'),
                      value: ThemeMode.system,
                      groupValue: activeThemeMode,
                      activeColor: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                      onChanged: (mode) {
                        if (mode != null) {
                          ref.read(themeModeProvider.notifier).setThemeMode(mode);
                        }
                      },
                    ),
                    const Divider(height: 1),
                    RadioListTile<ThemeMode>(
                      title: const Text('Light Mode'),
                      value: ThemeMode.light,
                      groupValue: activeThemeMode,
                      activeColor: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                      onChanged: (mode) {
                        if (mode != null) {
                          ref.read(themeModeProvider.notifier).setThemeMode(mode);
                        }
                      },
                    ),
                    const Divider(height: 1),
                    RadioListTile<ThemeMode>(
                      title: const Text('Dark Mode'),
                      value: ThemeMode.dark,
                      groupValue: activeThemeMode,
                      activeColor: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                      onChanged: (mode) {
                        if (mode != null) {
                          ref.read(themeModeProvider.notifier).setThemeMode(mode);
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // 2. Privacy Policy & Offline Statement
              Text(
                'Privacy Charter',
                style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.security_rounded,
                          color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '100% Privacy First',
                          style: textTheme.titleLarge?.copyWith(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'This application operates fully local on your device. There are no registration forms, no analytics trackers, no advertising nodes, and no telemetry pings. Your reading history, bookmarks, and quiz progress are stored exclusively on your local device storage.',
                      style: textTheme.bodyLarge?.copyWith(fontSize: 13.5),
                    ),
                    const Divider(height: 20),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      leading: Icon(
                        Icons.description_outlined,
                        color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                        size: 20,
                      ),
                      title: const Text('Read Full Privacy Policy'),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 12),
                      onTap: () => _showPrivacyPolicyDialog(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // 3. App Utilities (Share, Rate, Check Updates)
              Text(
                'Utility Desk',
                style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              GlassCard(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.share_outlined),
                      title: const Text('Share App'),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                      onTap: () => _showFeaturePlaceholder(context, 'Sharing'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.star_outline),
                      title: const Text('Rate App'),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                      onTap: () => _showFeaturePlaceholder(context, 'Rating'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.system_update_outlined),
                      title: const Text('Check for Updates'),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
                      onTap: () => _showFeaturePlaceholder(context, 'Update Check'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // 4. Data Deletion Wipe
              Text(
                'Data Maintenance',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.errorRed,
                ),
              ),
              const SizedBox(height: 10),
              GlassCard(
                borderColor: AppColors.errorRed.withValues(alpha: 0.4),
                child: ListTile(
                  leading: const Icon(Icons.delete_forever_outlined, color: AppColors.errorRed),
                  title: const Text(
                    'Reset Progress & Cache',
                    style: TextStyle(color: AppColors.errorRed, fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text('Permanently wipes bookmarks, progress, and scores.'),
                  onTap: () => _showResetConfirmDialog(context, ref),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
