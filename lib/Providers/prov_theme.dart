import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool isSelected = false;
  Color seedColor = Colors.black;

  ThemeMode get themeMode => isSelected ? ThemeMode.dark : ThemeMode.light;

  ThemeData get lightTheme {
    final base = ThemeData(
      fontFamily: 'PlaywriteNZBasic',

      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: Brightness.light,
      ),
    );

    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: Color(0xFFB71C1C),
        foregroundColor: base.colorScheme.onPrimary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 20),
          backgroundColor: const Color(0xFFB71C1C),
          foregroundColor: base.colorScheme.surfaceContainer,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
      bottomAppBarTheme: const BottomAppBarThemeData(
        color: Color.fromARGB(255, 201, 102, 102),
      ),
    );
  }

  ThemeData get darkTheme {
    final base = ThemeData(
      fontFamily: 'PlaywriteNZBasic',
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: Brightness.dark,
      ),
    );

    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF3E2723), // بني غامق
        foregroundColor: Colors.white,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 20),
          backgroundColor: Color(0xFF4E342E), // بني أفتح شوي
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
      bottomAppBarTheme: const BottomAppBarThemeData(color: Color(0xFF3E2723)),
    );
  }

  void toggleTheme() {
    isSelected = !isSelected;
    notifyListeners();
  }

  void changeSeedColor(Color color) {
    seedColor = color;
    notifyListeners();
  }
}
