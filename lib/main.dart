import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'core/storage/local_storage.dart';
import 'core/storage/app_state_providers.dart';
import 'features/splash/presentation/splash_screen.dart';

void main() async {
  // Ensure Flutter engine services are available before running storage setup
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Shared Preferences persistent storage
  await LocalStorage.init();

  runApp(
    const ProviderScope(
      child: LegalSectionsApp(),
    ),
  );
}

class LegalSectionsApp extends ConsumerWidget {
  const LegalSectionsApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'Legal Sections',
      debugShowCheckedModeBanner: false,
      
      // Theme definitions
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      
      // Start flow with premium animated Splash Screen
      home: const SplashScreen(),
    );
  }
}
