import 'package:flutter/material.dart';
import 'pages/splash_page.dart';

void main() {
  runApp(const LaporinBandungApp());
}

class LaporinBandungApp extends StatelessWidget {
  const LaporinBandungApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laporin Bandung',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1565C0),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1565C0),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blue,
        ),
      ),
      home: const SplashPage(),
    );
  }
}
