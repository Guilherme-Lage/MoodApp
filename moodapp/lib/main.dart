import 'package:flutter/material.dart';
import 'pages/mood_page.dart'; 
import 'package:device_preview/device_preview.dart';

void main() {//onde o app comeca

  runApp(
    DevicePreview (
      builder: (context) => MoodApp(),
  ),
  );
    
}


class MoodApp extends StatelessWidget {
  const MoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MoodPage(),
    );
  }
}
