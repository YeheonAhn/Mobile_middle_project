import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ApplePuzzleApp());
}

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
        fontFamily: 'Pretendard', // 기본 폰트가 없을 경우 기본 시스템 폰트 사용
      ),
      home: const HomeScreen(),
    );
  }
}
