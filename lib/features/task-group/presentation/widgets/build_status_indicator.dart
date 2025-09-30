import 'package:app/features/task-group/data/models/task_group_model.dart';
import 'package:app/features/task-group/presentation/widgets/build_status_indicator_item.dart';
import 'package:flutter/material.dart';

Widget buildStatusIndicator(TaskGroup taskGroup) {
  return Wrap(
    spacing: 100,
    runSpacing: 0,
    alignment: WrapAlignment.start,
    children: [
      buildStatusIndicatorItem(
        '${taskGroup.notStartedCount} Not Started',
        Colors.red,
      ),
      SizedBox(width: 12),
      buildStatusIndicatorItem(
        '${taskGroup.ongoingCount} On Going',
        Colors.orange,
      ),
      SizedBox(height: 4),
      buildStatusIndicatorItem(
        '${taskGroup.completedCount} Completed',
        Colors.green,
      ),
    ],
  );
}