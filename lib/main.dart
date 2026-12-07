
import 'package:flutter/material.dart';
import 'app/modules/home/views/home_view.dart';

void main() {
  runApp(const SpotifyApp());
}

class SpotifyApp extends StatelessWidget {
  const SpotifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spotify UI',
      theme: ThemeData.dark(),
      home: const HomeView(),
    );
  }
}
