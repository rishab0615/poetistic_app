import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'features/feed/view/poetry_feed_screen.dart';

void main() {
  runApp(const ProviderScope(child: PoetisticApp()));
}

class PoetisticApp extends StatelessWidget {
  const PoetisticApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const PoetryFeedScreen(),
    );
  }
}
