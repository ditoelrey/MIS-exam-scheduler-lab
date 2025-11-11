import 'package:examscheduler_app/widgets/detail_data.dart';
import 'package:examscheduler_app/widgets/detail_title.dart';
import 'package:flutter/material.dart';
import '../models/exam_model.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;


    final Color mainColor =
    exam.passed ? Colors.green.shade600 : Colors.redAccent.shade700;
    final Color backgroundColor =
    exam.passed ? Colors.green.shade50 : Colors.red.shade50;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: mainColor,
        foregroundColor: Colors.white,
        title: Text(exam.subject.toUpperCase()),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            DetailTitle(
              subject: exam.subject,
              color: mainColor,
            ),
            const SizedBox(height: 30),
            DetailData(exam: exam, color: mainColor),
          ],
        ),
      ),
    );
  }
}
