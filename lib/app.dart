import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

class ApplePuzzleApp extends StatelessWidget {
  const ApplePuzzleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '숫자 사과 퍼즐',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        useMaterial3: true,
        fontFamily: 'Pretendard',
      ),
      home: const HomeScreen(),
    );
  }
}
