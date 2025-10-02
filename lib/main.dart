import 'package:flutter/material.dart';
import 'package:news_app/homescreen.dart';
import 'package:news_app/splash.dart';
void main(List<String> args) {
  runApp(NewsApp());
}
class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
     routes: {
        "Home Screen": (context) => const PrimaryHomescreen(),
      },
      home: const Splash()

      
    );
  }
}