class AppleCell {
  final int row;
  final int col;
  final int number;
  bool removed;

  AppleCell({
    required this.row,
    required this.col,
    required this.number,
    this.removed = false,
  });
}
