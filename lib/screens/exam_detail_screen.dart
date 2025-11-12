import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;
  const ExamDetailScreen({super.key, required this.exam});

  String _two(int n) => n.toString().padLeft(2, '0');

  String get dateLabel {
    final d = exam.dateTime;
    return '${_two(d.day)}.${_two(d.month)}.${d.year}';
  }

  String get timeLabel {
    final d = exam.dateTime;
    return '${_two(d.hour)}:${_two(d.minute)}';
  }

  String remainingLabel() {
    final now = DateTime.now();
    final diff = exam.dateTime.difference(now);

    final totalHours = diff.inHours;
    final days = (totalHours ~/ 24).abs();
    final hours = (totalHours % 24).abs();

    if (diff.isNegative) {
      return 'Испитот е поминат пред $days дена, $hours часа';
    } else {
      return '$days дена, $hours часа';
    }
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam.subjectName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined),
                    const SizedBox(width: 8),
                    Text('Датум: $dateLabel'),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.access_time),
                    const SizedBox(width: 8),
                    Text('Време: $timeLabel'),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.location_on_outlined),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Wrap(
                        spacing: 6,
                        runSpacing: -6,
                        children: exam.rooms
                            .map((r) => Chip(
                          label: Text(r),
                          materialTapTargetSize:
                          MaterialTapTargetSize.shrinkWrap,
                        ))
                            .toList(),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
                Row(
                  children: [
                    const Icon(Icons.hourglass_bottom),
                    const SizedBox(width: 8),
                    Text(
                      isPast
                          ? remainingLabel()
                          : 'Преостанува: ${remainingLabel()}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
