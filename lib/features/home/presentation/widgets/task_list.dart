import 'package:app/features/task/presentation/pages/task_detail_bottom_sheet.dart';
import 'package:flutter/material.dart';

import 'package:app/features/home/presentation/widgets/task_item.dart';
import 'package:app/features/task/data/models/task_model.dart';

class TaskList extends StatelessWidget {
  final List<Task> tasks;
  const TaskList({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return tasks.isEmpty
        ? const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 32,
        ),
        child: Text(
          "No tasks yet. Let's create one!",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      ),
    )
        : ListView.builder(
      padding: EdgeInsets.only(
          top: 8,
          bottom: 8
      ),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskItem(
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: TaskDetailBottomSheet(task: task, myRole: task.myRole ?? 'viewer'),
                );
              }
            );
          },
          taskName: task.name,
          taskTime: task.time,
          taskGroupName: task.groupName!,
          taskProgress: task.progress,
        );
      },
    );
  }
}