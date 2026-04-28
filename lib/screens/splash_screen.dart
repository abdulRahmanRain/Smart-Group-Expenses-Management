import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/colors.dart';
import 'home_screen.dart';
import '../utils/constants.dart';

class SplashScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  void _navigateAfterDelay() {
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryGreen.withOpacity(0.1),
              AppColors.surfaceGray,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo
                Text(
                  'SmartSplit',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryGreen,
                  ),
                ).animate().scale(duration: 800.ms).shimmer(),

                SizedBox(height: 8),

                // Tagline
                Text(
                  'GROUPS',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryBlue,
                  ),
                ).animate().fadeIn(delay: 200.ms),

                SizedBox(height: 32),

                Text(
                  '"One person pays now. Everyone settles smartly later."',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textLight,
                    height: 1.5,
                  ),
                ).animate().fadeIn(delay: 400.ms),

                SizedBox(height: 48),

                // Loading indicator
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation(AppColors.primaryGreen),
                ).animate().rotate(),

                SizedBox(height: 16),

                Text(
                  'Loading your groups...',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ).animate().fadeIn(),
          ),
        ),
      ),
    );
  }
}
