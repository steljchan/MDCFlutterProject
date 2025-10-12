import 'package:flutter/material.dart';
import 'package:idol/login.dart';
import 'colors.dart';
import 'supplemental/cut_corners_border.dart';
import 'backdrop.dart';
import 'category_menu_page.dart';
import 'model/product.dart';
import 'home.dart';

class IdolApp extends StatefulWidget {
  const IdolApp({Key? key}) : super(key: key);

  @override
  _IdolAppState createState() => _IdolAppState();
}

class _IdolAppState extends State<IdolApp> {
  Category _currentCategory = Category.all;

  void _onCategoryTap(Category category) {
    setState(() {
      _currentCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'I:dol',
      theme: _kIdolTheme,
      initialRoute: '/login', // 🔹 Mulai dari halaman login
      routes: {
        '/login': (BuildContext context) => const LoginPage(),
        '/': (BuildContext context) => Backdrop(
              currentCategory: _currentCategory,
              frontLayer: HomePage(category: _currentCategory),
              backLayer: CategoryMenuPage(
                currentCategory: _currentCategory,
                onCategoryTap: _onCategoryTap,
              ),
              frontTitle: const Text('I:dol'),
              backTitle: const Text('Menu'),
            ),
      },
    );
  }
}

final ThemeData _kIdolTheme = _buildIdolTheme();

ThemeData _buildIdolTheme() {
  final ThemeData base = ThemeData.light();
  return base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      primary: kIdolPink100,
      onPrimary: kIdolBrown900,
      secondary: kIdolPink400,
      onSecondary: kIdolBrown900,
      error: kIdolErrorRed,
    ),
    scaffoldBackgroundColor: kIdolBackgroundWhite,
    cardColor: kIdolSurfaceWhite,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kIdolPink300,
        foregroundColor: Colors.white,
        elevation: 8,
        textStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
        shape: const BeveledRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(7.0)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: kIdolPink400,
        shape: const BeveledRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(7.0)),
        ),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: kIdolPink100,
      foregroundColor: kIdolBrown900,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'Rubik',
        fontWeight: FontWeight.bold,
        fontSize: 20,
        color: kIdolBrown900,
      ),
    ),
    iconTheme: const IconThemeData(
      color: kIdolPink400,
      size: 24,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: CutCornersBorder(),
      focusedBorder: CutCornersBorder(
        borderSide: BorderSide(
          width: 2.0,
          color: kIdolBrown900,
        ),
      ),
      floatingLabelStyle: TextStyle(
        color: kIdolBrown900,
      ),
    ),
    textTheme: _buildIdolTextTheme(base.textTheme),
  );
}

TextTheme _buildIdolTextTheme(TextTheme base) {
  return base
      .copyWith(
        headlineSmall: base.headlineSmall?.copyWith(
          fontWeight: FontWeight.w600,
          fontSize: 24.0,
        ),
        titleLarge: base.titleLarge?.copyWith(
          fontSize: 18.0,
          fontWeight: FontWeight.w500,
        ),
        bodyMedium: base.bodyMedium?.copyWith(
          fontSize: 16.0,
          fontWeight: FontWeight.w400,
        ),
        labelSmall: base.labelSmall?.copyWith(
          fontSize: 14.0,
          fontWeight: FontWeight.w400,
        ),
      )
      .apply(
        fontFamily: 'Rubik',
        displayColor: kIdolBrown900,
        bodyColor: kIdolBrown900,
      );
}
