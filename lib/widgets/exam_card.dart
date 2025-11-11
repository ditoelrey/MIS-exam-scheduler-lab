import 'package:flutter/material.dart';

import '../models/exam_model.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/details", arguments: exam);
      },


    child: Card(
        color: exam.passed ? Colors.green.shade100 : Colors.red.shade100,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color:  exam.passed ? Colors.green.shade700 : Colors.red.shade700, width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(exam.subject,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 18, color: Colors.brown),
                  const SizedBox(width: 6),
                  Text(
                    "${exam.date.day}.${exam.date.month}.${exam.date.year}  "
                        "${exam.date.hour}:${exam.date.minute.toString().padLeft(2, '0')}",
                    style: TextStyle(
                      color:  Colors.brown.shade900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.meeting_room, size: 18, color: Colors.brown),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(exam.rooms.join(", "),
                        style:  TextStyle(color: Colors.brown.shade900)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
