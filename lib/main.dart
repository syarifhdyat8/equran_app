import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/surah_list_screen.dart';
import 'screens/surah_detail_screen.dart';
import 'screens/about_screen.dart';

void main() {
  runApp(const EquranApp());
}

class EquranApp extends StatelessWidget {
  const EquranApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF2E7D32);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Quran',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryGreen,
          primary: primaryGreen,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      ),
      home: const SplashScreen(),
      routes: {
        SurahListScreen.routeName: (_) => const SurahListScreen(),
        AboutScreen.routeName: (_) => const AboutScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == SurahDetailScreen.routeName) {
          final nomor = settings.arguments as int;
          return MaterialPageRoute(
            builder: (_) => SurahDetailScreen(nomorSurah: nomor),
          );
        }
        return null;
      },
    );
  }
}
