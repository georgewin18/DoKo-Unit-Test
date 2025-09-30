import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:app/features/task-group/data/models/task_group_model.dart';

Widget buildUpdateInfo(TaskGroup taskGroup) {
  final dateToShow = taskGroup.updatedAt ?? taskGroup.createdAt;
  final label = taskGroup.updatedAt != null ? 'Updated' : 'Created';

  String formatDate(DateTime? date) {
    if (date == null) return 'N/A';
    return DateFormat('dd/MM/yyyy HH:mm').format(date.toLocal());
  }

  return Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Text(
        '$label: ${formatDate(dateToShow)}',
        style: TextStyle(fontSize: 11, color: Colors.grey[400]),
      ),
    ],
  );
}