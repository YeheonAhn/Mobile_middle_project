import 'package:flutter/material.dart';
import '../models/apple_cell.dart';

class AppleTile extends StatelessWidget {
  final AppleCell cell;
  final bool isSelected;

  const AppleTile({
    super.key,
    required this.cell,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (cell.removed) {
      return const SizedBox.shrink();
    }

    return Container(
      decoration: BoxDecoration(
        color: isSelected ? Colors.yellow.withOpacity(0.5) : Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Container(
          width: 30,
          height: 30,
          decoration: const BoxDecoration(
            color: Colors.red,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '${cell.number}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
