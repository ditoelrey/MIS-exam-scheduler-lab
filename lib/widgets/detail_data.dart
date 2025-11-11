import 'package:flutter/material.dart';
import '../models/exam_model.dart';
import 'dart:math';

class DetailData extends StatelessWidget {
  final Exam exam;
  final Color color;

  const DetailData({super.key, required this.exam, required this.color});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final remaining = exam.date.isAfter(now)
        ? exam.date.difference(now)
        : Duration.zero;


    final days = remaining.inDays;
    final hours = remaining.inHours - (days * 24);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Детали за испитот",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 16),
          _infoRow(Icons.calendar_today, "Датум:",
              "${exam.date.day}.${exam.date.month}.${exam.date.year}", color),
          _infoRow(Icons.access_time, "Време:",
              "${exam.date.hour.toString().padLeft(2, '0')}:${exam.date.minute.toString().padLeft(2, '0')}",
              color),
          _infoRow(Icons.meeting_room, "Простории:",
              exam.rooms.join(", "), color),
          const Divider(height: 30, thickness: 1.2),
          _infoRow(
            Icons.hourglass_bottom,
            "Преостанато време:",
            days > 0 || hours > 0
                ? "$days дена, $hours часа"
                : "Испитот е завршен",
            color,
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(color: Colors.black54, fontSize: 18),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}