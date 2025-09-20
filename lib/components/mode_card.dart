import 'package:flutter/material.dart';

class ModeCard extends StatelessWidget {
  final bool isRunning;
  final bool isBreak;
  final int focusDurationMinutes;
  final int breakDurationMinutes;
  final int totalSections;

  const ModeCard({
    super.key,
    required this.isRunning,
    required this.isBreak,
    required this.focusDurationMinutes,
    required this.breakDurationMinutes,
    required this.totalSections,
  });

  @override
  Widget build(BuildContext context) {
    if (!isRunning) {
      return Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoItem('Focus: $focusDurationMinutes min', Color(0xFF7B6EF2)),
              _infoItem('Break: $breakDurationMinutes min', Colors.green),
              _infoItem('Section: $totalSections', const Color(0xFFFFCC00)),
            ],
          ),
        ),
      );
    }

    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              isBreak ? 'Break' : 'Focus Mode',
              style: TextStyle(
                color: isBreak ? Colors.green : Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.circle,
                  color: isBreak ? Colors.green : Color(0xFF7B6EF2),
                  size: 12,
                ),
                SizedBox(width: 8),
                Text(
                  '${isBreak ? breakDurationMinutes : focusDurationMinutes} min',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoItem(String label, Color color) {
    return Row(
      children: [
        Icon(Icons.circle, color: color, size: 14),
        SizedBox(width: 2),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
