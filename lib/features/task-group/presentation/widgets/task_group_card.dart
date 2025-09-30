import 'package:flutter/material.dart';

import 'package:app/features/task-group/data/models/task_group_model.dart';
import 'package:app/features/task-group/presentation/widgets/build_progress_indicator.dart';
import 'package:app/features/task-group/presentation/widgets/build_task_group_info.dart';

class TaskGroupCard extends StatelessWidget {
  final TaskGroup taskGroup;

  const TaskGroupCard({
    super.key,
    required this.taskGroup,
  });

  double getTotalTasks(int notStarted, int ongoing, int completed) {
    final total = notStarted + ongoing + completed;
    return total.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final totalTasks = getTotalTasks(
      taskGroup.notStartedCount,
      taskGroup.ongoingCount,
      taskGroup.completedCount,
    );

    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border:Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            buildProgressIndicator(taskGroup.completedCount.toDouble(), totalTasks),
            const SizedBox(width: 16),
            Expanded(
              child: buildTaskGroupInfo(
                  context,
                  taskGroup: taskGroup
              ),
            ),
          ],
        ),
      ),
    );
  }
}