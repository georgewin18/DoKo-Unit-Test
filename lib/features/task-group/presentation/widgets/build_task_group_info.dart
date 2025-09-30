import 'package:app/features/task-group/data/models/task_group_model.dart';
import 'package:app/features/task-group/presentation/widgets/build_status_indicator.dart';
import 'package:app/features/task-group/presentation/widgets/build_update_info.dart';
import 'package:flutter/material.dart';

Widget buildTaskGroupInfo(BuildContext context, {
  required TaskGroup taskGroup,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        taskGroup.name,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      const SizedBox(height: 4),
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            'Created by ',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
          Text(
            taskGroup.ownerUsername,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
      const Divider(
        thickness: 2,
      ),
      SizedBox(height: 8),
      buildStatusIndicator(taskGroup),
      SizedBox(height: 8),
      buildUpdateInfo(taskGroup),
    ],
  );
}