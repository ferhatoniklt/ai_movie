import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const FilmApp());
}

class FilmApp extends StatelessWidget {
  const FilmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Film Tavsiye Uygulaması',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}