import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

Widget buildProgressIndicator(double completedTasks, double totalTasks) {
  return CircularPercentIndicator(
    radius: 30.0,
    lineWidth: 10.0,
    percent: totalTasks != 0 ? completedTasks / totalTasks : 0,
    center: Text(
      '${completedTasks.round()}/${totalTasks.round()}',
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    ),
    progressColor: Color(0xFF7B6EF2),
    backgroundColor: Color(0xFFD9D9D9),
    circularStrokeCap: CircularStrokeCap.round,
  );
}