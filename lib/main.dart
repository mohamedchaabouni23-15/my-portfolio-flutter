import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

/// Widget racine : configure le thème et la première page.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyPortfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(AppColors.accents[0]), // thème sombre, Safran
      home: const HomePage(),
    );
  }
}
