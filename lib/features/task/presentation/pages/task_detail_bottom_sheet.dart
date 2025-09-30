import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:app/features/task/presentation/widgets/build_input_decoration.dart';
import 'package:app/features/task/presentation/widgets/build_progress_indicator_bar.dart';
import 'package:app/features/task/presentation/widgets/build_section_title.dart';
import 'package:app/features/task/presentation/widgets/built_options_menu.dart';
import 'package:app/features/task/data/models/task_model.dart';

class TaskDetailBottomSheet extends StatelessWidget {
  final Task task;
  final String myRole;

  const TaskDetailBottomSheet({
    super.key,
    required this.task,
    required this.myRole,
  });

  @override
  Widget build(BuildContext context) {
    final taskNameController = TextEditingController(text: task.name);
    final notesController = TextEditingController(text: task.description);
    final attachmentController = TextEditingController(text: task.attachment);
    final progressValue = (task.progress).toDouble();

    final bool canEdit = myRole == 'editor';

    DateTime combinedDate = DateTime(
      task.date.year,
      task.date.month,
      task.date.day,
      task.time.hour,
      task.time.minute,
    );

    final String formattedDate = DateFormat('EEE, dd MMM yyyy HH:mm')
        .format(combinedDate);
    final deadlineController = TextEditingController(text: formattedDate);

    return DraggableScrollableSheet(
      initialChildSize: 0.8,
      maxChildSize: 0.9,
      expand: false,
      builder: (_, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            children: [
              Center(
                child: Container(
                  width: 60,
                  height: 5,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Color(0xFFB6AFF6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Detail Task',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (canEdit) buildOptionsMenu(context, task),
                ],
              ),
              const SizedBox(height: 16),

              buildSectionTitle('Task Name', isRequired: true),
              TextFormField(
                controller: taskNameController,
                readOnly: true,
                style: const TextStyle(fontSize: 14),
                decoration: buildInputDecoration(''),
              ),
              const SizedBox(height: 16),

              buildSectionTitle('Deadline', isRequired: true),
              TextFormField(
                controller: deadlineController,
                readOnly: true,
                style: const TextStyle(fontSize: 14),
                decoration: buildInputDecoration(''),
              ),
              const SizedBox(height: 16),

              buildSectionTitle('Notes'),
              TextFormField(
                controller: notesController,
                readOnly: true,
                style: const TextStyle(fontSize: 14),
                decoration: buildInputDecoration('').copyWith(alignLabelWithHint: true),
                maxLines: 3,
              ),
              const SizedBox(height: 16),

              buildSectionTitle('Attachment'),
              TextFormField(
                controller: attachmentController,
                decoration: buildInputDecoration(''),
                keyboardType: TextInputType.url,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                readOnly: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return null;
                  }

                  final urlRegex = RegExp(
                    r'^(https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|www\.[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|https?:\/\/[a-zA-Z0-9]+\.[^\s]{2,}|[a-zA-Z0-9]+\.[^\s]{2,})$',
                    caseSensitive: false,
                  );

                  if (!urlRegex.hasMatch(value)) {
                    return 'Please enter a valid link (e.g., https://...)';
                  }
                  return null;
                },
                style: const TextStyle(
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),

              buildSectionTitle('Progress'),
              const SizedBox(height: 8),
              BuildProgressIndicatorBar(progress: progressValue),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}