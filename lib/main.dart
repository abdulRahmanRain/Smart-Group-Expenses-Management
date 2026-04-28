import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartsplit_groups/screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    ProviderScope(
      child: SmartSplitGroupsApp(),
    ),
  );
}

class SmartSplitGroupsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartSplit Groups',
      theme: AppTheme.lightTheme,
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}