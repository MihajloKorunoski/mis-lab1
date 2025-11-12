import 'package:flutter/material.dart';

class ExamCountBadge extends StatelessWidget {
  final int count;
  const ExamCountBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.list_alt),
            const SizedBox(width: 8),
            const Text(
              'Вкупно испити:',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 14,
              child: Text(
                '$count',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
