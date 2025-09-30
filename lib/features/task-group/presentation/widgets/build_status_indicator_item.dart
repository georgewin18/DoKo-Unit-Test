import 'package:flutter/material.dart';

Widget buildStatusIndicatorItem(String text, Color color) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 6,
        height: 6,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle
        ),
      ),
      SizedBox(width: 4),
      Text(
        text,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600]
        )
      ),
    ],
  );
}
