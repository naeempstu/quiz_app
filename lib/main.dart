import 'package:flutter/material.dart';

import 'app_routes.dart';
import 'models/quiz_session.dart';
import 'screens/home_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      initialRoute: AppRoutes.splash,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C4CF6),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF1F1F1F),
          centerTitle: false,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        chipTheme: ChipThemeData(
          backgroundColor: const Color(0xFFF3EEFF),
          selectedColor: const Color(0xFF6C4CF6),
          labelStyle: const TextStyle(color: Color(0xFF4A3AB3)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6C4CF6),
            foregroundColor: Colors.white,
            minimumSize: const Size(0, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
      ),
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.splash:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => const SplashScreen(),
            );
          case AppRoutes.home:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => const HomeScreen(),
            );
          case AppRoutes.quiz:
            final session = settings.arguments as QuizSession;
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => QuizScreen(session: session),
            );
          case AppRoutes.result:
            final resultArguments = settings.arguments as QuizResultArguments;
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => ResultScreen(result: resultArguments),
            );
          default:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => const SplashScreen(),
            );
        }
      },
    );
  }
}
