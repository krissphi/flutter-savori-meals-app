import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:savori/core/navigation/navigation_screen.dart';


void main() async {
  await Hive.initFlutter();
  await Hive.openBox<String>('favoritesBox');
  runApp(ProviderScope(child: const MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.deepOrangeAccent,
        foregroundColor: Colors.white,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.deepOrangeAccent,
        unselectedItemColor: Colors.grey,
      ),
      scaffoldBackgroundColor: Colors.grey[200],
      textTheme: GoogleFonts.montserratTextTheme(),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: Scaffold(body: const NavigationScreen()),
    );
  }
}
