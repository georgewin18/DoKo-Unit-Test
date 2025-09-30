import 'package:flutter/material.dart';

import 'package:app/features/task-group/presentation/widgets/task_item.dart';
import 'package:app/features/task/data/models/task_model.dart';
import 'package:app/features/task/presentation/pages/task_detail_bottom_sheet.dart';

class TaskList extends StatelessWidget {
  final List<Task> tasks;
  final String myRole;

  const TaskList({
    super.key,
    required this.tasks,
    required this.myRole,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Tasks",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        const Padding(
          padding: EdgeInsets.only(
              bottom: 8
          ),
          child: Divider(
            color: Colors.grey,
            thickness: 1,
          ),
        ),

        Expanded(
          child: tasks.isEmpty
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
            padding: EdgeInsets.only(bottom: 64),
            itemCount: tasks.length,
            shrinkWrap: true,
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
                          child: TaskDetailBottomSheet(task: task, myRole: myRole),
                        );
                      }
                  );
                },
                taskName: task.name,
                taskTime: task.time,
                taskDescription: task.description,
                taskAttachment: task.attachment,
                taskProgress: task.progress,
              );
            },
          ),
        ),
      ],
    );
  }
}