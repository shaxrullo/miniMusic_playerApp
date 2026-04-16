import 'package:flutter/material.dart';
import 'package:music_player/music_player/homepage.dart';
import 'package:music_player/music_player/music_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MusicProvider()),
      ],
      child: MyApp(), // ✅ MyApp ni o'raydi, barcha sahifalar ko'ra oladi
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homepage(),
    );
  }
}