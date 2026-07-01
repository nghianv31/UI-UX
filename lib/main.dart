import 'package:flutter/material.dart';
import 'screens/main_scaffold.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UI/UX Patterns Handover',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue, // Theme màu đơn giản, hiện đại và sáng sủa
        ),
        useMaterial3: true,
      ),
      home: const MainScaffold(),
    );
  }
}