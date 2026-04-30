import 'package:flutter/material.dart';
import '../models/apple_cell.dart';
import '../controllers/game_controller.dart';
import 'apple_tile.dart';

class AppleBoard extends StatefulWidget {
  final GameController controller;

  const AppleBoard({super.key, required this.controller});

  @override
  State<AppleBoard> createState() => _AppleBoardState();
}

class _AppleBoardState extends State<AppleBoard> {
  Offset? _dragStart;
  Offset? _dragCurrent;
  final List<AppleCell> _selectedCells = [];
  final Map<int, Rect> _cellRects = {};
  double _lastWidth = 0;
  double _lastHeight = 0;

  void _updateSelection(Offset start, Offset current) {
    final selectionRect = Rect.fromPoints(start, current);
    _selectedCells.clear();

    for (int i = 0; i < widget.controller.cells.length; i++) {
      final cell = widget.controller.cells[i];
      if (cell.removed) continue;

      final rect = _cellRects[i];
      if (rect != null && selectionRect.overlaps(rect)) {
        _selectedCells.add(cell);
      }
    }
    setState(() {});
  }

  int _calculateSum() {
    return _selectedCells.fold(0, (sum, cell) => sum + cell.number);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double cellWidth = constraints.maxWidth / GameController.cols;
        final double cellHeight = constraints.maxHeight / GameController.rows;
        final double aspectRatio = cellWidth / cellHeight;

        // Recalculate rects if dimensions changed
        if (_lastWidth != constraints.maxWidth || _lastHeight != constraints.maxHeight) {
          _lastWidth = constraints.maxWidth;
          _lastHeight = constraints.maxHeight;
          _cellRects.clear();
          for (int i = 0; i < widget.controller.cells.length; i++) {
            final cell = widget.controller.cells[i];
            _cellRects[i] = Rect.fromLTWH(
              cell.col * cellWidth,
              cell.row * cellHeight,
              cellWidth,
              cellHeight,
            );
          }
        }

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onPanStart: (details) {
            setState(() {
              _dragStart = details.localPosition;
              _dragCurrent = details.localPosition;
            });
            _updateSelection(_dragStart!, _dragCurrent!);
          },
          onPanUpdate: (details) {
            setState(() {
              _dragCurrent = details.localPosition;
            });
            _updateSelection(_dragStart!, _dragCurrent!);
          },
          onPanEnd: (details) {
            if (_calculateSum() == 10) {
              widget.controller.removeApples(List.from(_selectedCells));
            }
            setState(() {
              _dragStart = null;
              _dragCurrent = null;
              _selectedCells.clear();
            });
          },
          child: Stack(
            children: [
              // Background to ensure touch hits even in empty areas
              Container(color: Colors.transparent),
              GridView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: GameController.cols,
                  childAspectRatio: aspectRatio,
                ),
                itemCount: widget.controller.cells.length,
                itemBuilder: (context, index) {
                  final cell = widget.controller.cells[index];
                  return AppleTile(
                    cell: cell,
                    isSelected: _selectedCells.contains(cell),
                  );
                },
              ),
              if (_dragStart != null && _dragCurrent != null)
                Positioned.fromRect(
                  rect: Rect.fromPoints(_dragStart!, _dragCurrent!),
                  child: IgnorePointer(
                    child: Container(
                      decoration: BoxDecoration(
                        color: _calculateSum() == 10
                            ? Colors.red.withOpacity(0.3)
                            : Colors.blue.withOpacity(0.3),
                        border: Border.all(
                          color: _calculateSum() == 10 ? Colors.red : Colors.blue,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
