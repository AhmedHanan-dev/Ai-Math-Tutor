import 'package:flutter/material.dart';
import 'package:math_tutor/core/theme/app_theme.dart';
import 'package:math_tutor/features/home/presentation/screens/home_screen.dart';

class AIMathTutorApp extends StatelessWidget {
  const AIMathTutorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Math Tutor',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );
  }
}
