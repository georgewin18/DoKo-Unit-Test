import 'package:flutter/material.dart';

class BuildProgressIndicatorBar extends StatelessWidget {
  final double progress;

  const BuildProgressIndicatorBar({
    super.key,
    required this.progress
  });

  @override
  Widget build(BuildContext context) {
    Color progressColor;
    if (progress < 50) {
      progressColor = Colors.red;
    } else if (progress < 80) {
      progressColor = Colors.yellow;
    } else {
      progressColor = Colors.green;
    }

    return Row(
      children: [
        Expanded(
          child: LinearProgressIndicator(
            value: progress / 100,
            backgroundColor: Colors.grey.shade300,
            valueColor: AlwaysStoppedAnimation<Color>(progressColor),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 40,
          child: Text(
            '${progress.round()}%',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}