import 'package:flutter/material.dart';
import '../controllers/game_controller.dart';
import '../widgets/apple_board.dart';
import 'result_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late GameController _controller;

  @override
  void initState() {
    super.initState();
    _controller = GameController();
    _controller.startGame();
    _controller.addListener(_onControllerUpdate);
  }

  void _onControllerUpdate() {
    if (_controller.isGameOver) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultScreen(score: _controller.score),
          ),
        );
      }
    } else {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerUpdate);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('사과 따기!'),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '점수: ${_controller.score}',
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '남은 시간: ${_controller.timeLeft}s',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: _controller.timeLeft <= 10 ? Colors.red : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            // Progress bar for time
            LinearProgressIndicator(
              value: _controller.timeLeft / GameController.initialTime,
              backgroundColor: Colors.grey[200],
              color: _controller.timeLeft <= 10 ? Colors.red : Colors.green,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: AppleBoard(controller: _controller),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
