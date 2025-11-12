import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../screens/exam_detail_screen.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  const ExamCard({super.key, required this.exam});

  String _two(int n) => n.toString().padLeft(2, '0');

  String get dateLabel {
    final d = exam.dateTime;
    return '${_two(d.day)}.${_two(d.month)}.${d.year}';
  }

  String get timeLabel {
    final d = exam.dateTime;
    return '${_two(d.hour)}:${_two(d.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);

    final Color cardColor = isPast
        ? Colors.grey.shade200
        : Colors.blue.shade50;

    final Color sideStrip = isPast ? Colors.grey : Colors.blue;

    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
        );
      },
      child: Card(
        color: cardColor,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        elevation: 2,
        child: Row(
          children: [
            Container(width: 6, height: 110, color: sideStrip),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.subjectName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined, size: 18),
                        const SizedBox(width: 6),
                        Text(dateLabel),
                        const SizedBox(width: 12),
                        const Icon(Icons.access_time, size: 18),
                        const SizedBox(width: 6),
                        Text(timeLabel),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.location_on_outlined, size: 18),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Wrap(
                            spacing: 6,
                            runSpacing: -6,
                            children: exam.rooms
                                .map((r) => Chip(
                              padding: EdgeInsets.zero,
                              labelPadding:
                              const EdgeInsets.symmetric(horizontal: 8),
                              label: Text(r),
                              materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                            ))
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
