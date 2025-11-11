import 'package:examscheduler_app/screens/details.dart';
import 'package:examscheduler_app/screens/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ExamScheduler App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey.shade100),
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => const MyHomePage(),
        "/details": (context) => const DetailsPage(),
      },
    );
  }
}
