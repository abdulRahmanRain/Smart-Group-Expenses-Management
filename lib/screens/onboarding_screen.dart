import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_provider.dart';
import '../theme/colors.dart';
import '../utils/constants.dart';
import 'home_screen.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<String> _titles = [
    'Shared expenses get awkward',
    'Track instantly. Split fairly.',
    'Settle transparently without chasing.',
  ];
  final List<String> _subtitles = [
    'One person pays, everyone forgets.\nChasing friends kills the vibe.',
    'Scan receipt → Pick group → Done.\nZero friction, perfect fairness.',
    '"3 of 4 paid" nudges work.\nTrust scores keep it social.',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.primaryGreen.withOpacity(0.15),
                  AppColors.surfaceGray,
                  Colors.white,
                ],
              ),
            ),
          ),

          // PageView
          PageView(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            children: List.generate(3, (index) => _buildPage(index)),
          ),

          // Bottom Controls
          Positioned(
            bottom: Constants.kPaddingLarge,
            left: 0,
            right: 0,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: Constants.kPaddingMedium),
              child: Column(
                children: [
                  // Progress Dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (index) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? AppColors.primaryGreen
                              : Colors.white.withOpacity(0.5),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.primaryGreen.withOpacity(0.3),
                          ),
                        ),
                      )..animate().scale(
                        duration: Constants.fastAnimation,
                        begin: const Offset(0.5, 0.5),
                        end: const Offset(1.0, 1.0),
                      );
                    }),
                  ),

                  SizedBox(height: Constants.kSpacingL),

                  // Action Buttons
                  Row(
                    children: [
                      // Skip Button
                      Expanded(
                        child: TextButton(
                          onPressed: _skipOnboarding,
                          child: Text(
                            'Skip',
                            style: TextStyle(
                              color: AppColors.textLight,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: Constants.kSpacingM),

                      // Next / Get Started
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.primaryGreen,
                          borderRadius: BorderRadius.circular(Constants.kBorderRadiusMedium),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(Constants.kBorderRadiusMedium),
                            onTap: _currentPage < 2 ? _nextPage : _completeOnboarding,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: Constants.kPaddingMedium,
                                vertical: Constants.kPaddingSmall,
                              ),
                              child: Text(
                                _currentPage < 2 ? 'Next' : 'Get Started',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(int index) {
    return Padding(
      padding: EdgeInsets.all(Constants.kPaddingLarge),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Main Illustration
          Container(
            height: 220,
            child: _buildIllustration(index),
          ).animate().scale(
            duration: Constants.normalAnimation,
            delay: Duration(milliseconds: index * 200),
          ),

          SizedBox(height: Constants.kSpacingXL),

          // Title
          Text(
            _titles[index],
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ).animate().fadeIn(
            duration: Constants.normalAnimation,
            delay: Duration(milliseconds: 300 + index * 100),
          ),

          SizedBox(height: Constants.kSpacingL),

          // Subtitle
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              _subtitles[index],
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textLight,
                height: 1.5,
              ),
            ),
          ).animate().fadeIn(
            duration: Constants.slowAnimation,
            delay: Duration(milliseconds: 500 + index * 100),
          ),

          Spacer(),

          // Nepal/South Asia Context
          if (index == 0)
            Padding(
              padding: EdgeInsets.only(top: Constants.kSpacingXL),
              child: Column(
                children: [
                  Text(
                    'Pokhara trips, Kathmandu rent, office lunches',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.primaryBlue,
                    ),
                  ),
                  SizedBox(height: Constants.kSpacingM),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildContextIcon('🏔️', 'Trips'),
                      SizedBox(width: Constants.kSpacingL),
                      _buildContextIcon('🏠', 'Rent'),
                      SizedBox(width: Constants.kSpacingL),
                      _buildContextIcon('🍽️', 'Dining'),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildIllustration(int index) {
    List<Widget> illustrations = [
      // Screen 1: Problem - Awkward money chase
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Icon(Icons.sms_failed, size: 48, color: AppColors.errorRed),
                SizedBox(height: 12),
                Text('Pay me Rs 2000!', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CircleAvatar(radius: 24, backgroundColor: Colors.grey.shade300, child: Text('😬')),
              Icon(Icons.arrow_forward, size: 32, color: Colors.grey),
              CircleAvatar(radius: 24, backgroundColor: Colors.grey.shade300, child: Text('😤')),
            ],
          ),
        ],
      ),

      // Screen 2: Solution - Easy tracking
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
              Column(
                children: [
                  Icon(Icons.receipt_long, size: 36, color: AppColors.primaryGreen),
                  SizedBox(height: 8),
                  Text('3s', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
                ],
              ),
            ],
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(children: [Icon(Icons.camera_alt), Text('Scan')]),
              Column(children: [Icon(Icons.group), Text('Group')]),
              Column(children: [Icon(Icons.check), Text('Done')]),
            ],
          ),
        ],
      ),

      // Screen 3: Outcome - Social nudges
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primaryGreen.withOpacity(0.2), Colors.transparent],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(backgroundColor: AppColors.primaryGreen, radius: 16, child: Text('👤')),
                    SizedBox(width: 8),
                    Expanded(child: Text('3 of 4 paid', style: TextStyle(fontWeight: FontWeight.bold))),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildPaidCircle(true),
                    _buildPaidCircle(true),
                    _buildPaidCircle(true),
                    _buildPaidCircle(false),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ];

    return illustrations[index];
  }

  Widget _buildContextIcon(String emoji, String label) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
            ],
          ),
          child: Text(emoji, style: TextStyle(fontSize: 24)),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildPaidCircle(bool paid) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: paid ? AppColors.primaryGreen : Colors.grey.shade300,
        border: Border.all(color: paid ? Colors.white : Colors.transparent),
      ),
    );
  }

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: Constants.normalAnimation,
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipOnboarding() {
    _completeOnboarding();
  }

  void _completeOnboarding() {
    ref.read(currentUserProvider.notifier).updateTrustScore(92.5);

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => HomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }
}