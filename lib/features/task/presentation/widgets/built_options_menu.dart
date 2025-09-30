import 'package:app/features/task/presentation/widgets/delete_confirmation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:app/features/task/data/models/task_model.dart';
import 'package:app/features/task/presentation/manager/task_notifier.dart';

Widget buildOptionsMenu(
    BuildContext context,
    Task task,
    ) {
  return PopupMenuButton<String>(
    onSelected: (value) {
      if (value == 'edit') {
        context.push('/groups/${task.taskGroupId}/edit-task/${task.id}',
            extra: task
        );
      } else if (value == 'delete') {
        _onDeleteTask(context, task);
      }
    },
    itemBuilder: (context) => [
      const PopupMenuItem(
        value: 'edit',
        child: Row(
            children: [
              Icon(LucideIcons.pencil, size: 20),
              SizedBox(width: 8),
              Text('Edit')
            ]
        ),
      ),
      const PopupMenuItem(
        value: 'delete',
        child: Row(
            children: [
              Icon(
                  LucideIcons.trash,
                  size: 20,
                  color: Colors.red
              ),
              SizedBox(width: 8),
              Text(
                  'Delete',
                  style: TextStyle(color: Colors.red)
              )
            ]
        ),
      ),
    ],
    offset: const Offset(0, 40),
    child: Container(
      padding: const EdgeInsets.all(8),
      child: const Icon(
          Icons.more_horiz,
          color: Colors.black
      ),
    ),
  );
}

void _onDeleteTask(BuildContext context, Task task) async {
  final bool? confirm = await showDialog<bool>(
    context: context,
    builder: (context) => DeleteConfirmationDialog(taskName: task.name),
  );

  if (confirm == true && context.mounted) {
    try {
      await context.read<TaskNotifier>().removeTask(
        task.id, task.taskGroupId!,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Task deleted successfully'),
          backgroundColor: Colors.green,
        ),
      );
      context.pop();
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to delete task: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
