import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../models/apple_cell.dart';
import '../services/score_storage_service.dart';

class GameController extends ChangeNotifier {
  static const int rows = 10;
  static const int cols = 17;
  static const int initialTime = 120;

  final ScoreStorageService _storageService = ScoreStorageService();

  List<AppleCell> cells = [];
  int score = 0;
  int timeLeft = initialTime;
  Timer? _timer;
  bool isGameOver = false;

  void startGame() {
    _generateBoard();
    score = 0;
    timeLeft = initialTime;
    isGameOver = false;
    _startTimer();
    notifyListeners();
  }

  void _generateBoard() {
    cells = [];
    final random = Random();
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        cells.add(AppleCell(
          row: r,
          col: c,
          number: random.nextInt(9) + 1,
        ));
      }
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        timeLeft--;
        notifyListeners();
      } else {
        endGame();
      }
    });
  }

  void endGame() {
    _timer?.cancel();
    isGameOver = true;
    _storageService.saveHighScore(score);
    notifyListeners();
  }

  void removeApples(List<AppleCell> selectedCells) {
    int sum = selectedCells.fold(0, (prev, element) => prev + element.number);
    if (sum == 10) {
      for (var cell in selectedCells) {
        cell.removed = true;
      }
      score += selectedCells.length;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
