import 'package:flutter/material.dart';
import '../../home/presentation/main_nav_scaffold.dart';
import '../../../core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.65, curve: Curves.elasticOut),
      ),
    );

    _controller.forward();

    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    await Future.delayed(const Duration(milliseconds: 2500));
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => const MainNavScaffold(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: isDark ? AppColors.obsidianBg : AppColors.alabasterBg,
      body: SafeArea(
        child: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Opacity(
                opacity: _fadeAnimation.value,
                child: Transform.scale(
                  scale: _scaleAnimation.value,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Premium legal brand icon
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDark 
                              ? AppColors.midnightSurface 
                              : AppColors.parchmentSurface,
                          border: Border.all(
                            color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                            width: 1.5,
                          ),
                          boxShadow: isDark 
                              ? [] 
                              : [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 15,
                                    offset: const Offset(0, 5),
                                  )
                                ],
                        ),
                        child: Icon(
                          Icons.gavel_rounded,
                          size: 44,
                          color: isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                        ),
                      ),
                      const SizedBox(height: 24),
                      // App Name
                      Text(
                        'LEGAL SECTIONS',
                        style: textTheme.displayLarge?.copyWith(
                          fontSize: 28,
                          letterSpacing: 4,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : AppColors.charcoalText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Subtitle
                      Text(
                        'Indian Law Learning Platform',
                        style: textTheme.bodyMedium?.copyWith(
                          fontSize: 14,
                          letterSpacing: 1.5,
                          color: isDark ? AppColors.brassAccent.withOpacity(0.8) : AppColors.primaryBronze.withOpacity(0.8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 60),
                      // Progress / Minimal Indicator
                      SizedBox(
                        width: 40,
                        height: 2,
                        child: LinearProgressIndicator(
                          backgroundColor: isDark 
                              ? AppColors.deepSlate 
                              : AppColors.softClay,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isDark ? AppColors.brassAccent : AppColors.primaryBronze,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
