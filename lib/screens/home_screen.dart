import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_count_badge.dart';

class HomeScreen extends StatelessWidget {
  final List<Exam> exams;
  final String indexNumber;
  const HomeScreen({
    super.key,
    required this.exams,
    required this.indexNumber,
  });

  @override
  Widget build(BuildContext context) {
    final sorted = [...exams]..sort(
          (a, b) => a.dateTime.compareTo(b.dateTime),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за испити - $indexNumber'),
      ),
      body: ListView.builder(
        itemCount: sorted.length,
        itemBuilder: (ctx, i) => ExamCard(exam: sorted[i]),
      ),
      bottomNavigationBar: ExamCountBadge(count: sorted.length),
    );
  }
}
