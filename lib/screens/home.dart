import 'dart:convert';

import 'package:flutter/material.dart';

import '../models/exam_model.dart';
import '../widgets/exam_grid.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  final List<Exam> exams = [
    Exam(
      id: 1,
      subject: "Веб базирани системи",
      date: DateTime(2025, 9, 6, 9, 0),
      rooms: ["Лаб 3", "АМФ1"],
      passed: true,
    ),
    Exam(
      id: 2,
      subject: "Оперативни системи",
      date: DateTime(2025, 9, 9, 11, 0),
      rooms: ["АМФ2"],
      passed: true,
    ),
    Exam(
      id: 3,
      subject: "Бази на податоци",
      date: DateTime(2025, 9, 13, 10, 0),
      rooms: ["Лаб 2"],
      passed: true,
    ),
    Exam(
      id: 4,
      subject: "Мобилни информациски системи",
      date: DateTime(2025, 9, 18, 9, 30),
      rooms: ["АМФ1"],
      passed: true,
    ),
    Exam(
      id: 5,
      subject: "Интегрирани системи",
      date: DateTime(2025, 11, 15, 13, 0),
      rooms: ["Лаб 4", "АМФ3"],
      passed: false,
    ),
    Exam(
      id: 6,
      subject: "Администрација на системи",
      date: DateTime(2025, 11, 17, 8, 0),
      rooms: ["АМФ2"],
      passed: false,
    ),
    Exam(
      id: 7,
      subject: "Дискретна математика",
      date: DateTime(2025, 11, 19, 10, 0),
      rooms: ["Лаб 1"],
      passed: false,
    ),
    Exam(
      id: 8,
      subject: "Калкулус",
      date: DateTime(2025, 11, 21, 9, 0),
      rooms: ["АМФ1"],
      passed: false,
    ),
    Exam(
      id: 9,
      subject: "Маркетинг",
      date: DateTime(2025, 11, 23, 12, 0),
      rooms: ["Лаб 3", "АМФ2"],
      passed: false,
    ),
    Exam(
      id: 10,
      subject: "Основи на Веб дизајн",
      date: DateTime(2025, 11, 25, 9, 30),
      rooms: ["Лаб 5"],
      passed: false,
    ),
  ];

  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.redAccent.shade700,
        foregroundColor: Colors.white,
        title: const Text("Распоред за испити - 223000"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ExamGrid(exam: exams),
      ),
      floatingActionButton: FloatingActionButton.small(
        backgroundColor: Colors.redAccent.shade700,
        foregroundColor: Colors.white,
        onPressed: () {},
        child: Text(
          exams.length.toString(),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }


}
