import 'package:flutter/material.dart';
import 'package:news_nuggets/utils/app_constants.dart';
import 'package:news_nuggets/utils/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase initialization will be added here in later phases
  runApp(const NewsNuggetsApp());
}

class NewsNuggetsApp extends StatelessWidget {
  const NewsNuggetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const InitialScreen(),
    );
  }
}

class InitialScreen extends StatelessWidget {
  const InitialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
      ),
      body: const Center(
        child: Text(
          'Welcome to News Nuggets!\nPhase 1: Setup Complete',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
