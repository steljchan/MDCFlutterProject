import 'package:flutter/material.dart';
import 'home.dart';
import 'login.dart';

void main() {
  runApp(const IdolApp());
}

class AppColors {
  static const Color primaryPink = Color(0xFFFF86BC);
  static const Color blush = Color(0xFFF2AFBC);
  static const Color redWine = Color(0xFF9E182B);
  static const Color oatMilk = Color(0xFFF2E0D2);
  static const Color roseQuartz = Color(0xFFF9CBD6);
}

class IdolApp extends StatelessWidget {
  const IdolApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'I:dol',
      initialRoute: '/login',
      routes: {
        '/': (context) => const HomePage(),
        '/login': (context) => const LoginPage(),
      },
      theme: ThemeData(
        // Skema warna
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: AppColors.primaryPink,
          onPrimary: Colors.white,
          secondary: AppColors.blush,
          onSecondary: Colors.black,
          error: AppColors.redWine,
          onError: Colors.white,
          background: AppColors.oatMilk,
          onBackground: Colors.black,
          surface: AppColors.roseQuartz,
          onSurface: Colors.black,
        ),

        scaffoldBackgroundColor: AppColors.oatMilk,

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primaryPink,
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.redWine,
            foregroundColor: Colors.white,
            shape: BeveledRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.roseQuartz,
          border: const OutlineInputBorder(),
        ),

        fontFamily: 'Roboto',
      ),
    );
  }
}
