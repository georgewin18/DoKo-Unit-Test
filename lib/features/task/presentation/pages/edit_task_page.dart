import 'package:app/features/task/presentation/widgets/discard_confirmation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:app/features/task/data/models/task_model.dart';
import 'package:app/features/task/presentation/manager/task_notifier.dart';
import 'package:app/features/task/presentation/widgets/build_input_decoration.dart';
import 'package:app/features/task/presentation/widgets/build_progress_slider.dart';
import 'package:app/features/task/presentation/widgets/build_section_title.dart';
import 'package:app/features/task/presentation/widgets/select_datetime.dart';

class EditTaskPage extends StatefulWidget {
  final int taskGroupId;
  final Task task;

  const EditTaskPage({
    super.key,
    required this.taskGroupId,
    required this.task
  });

  @override
  State<EditTaskPage> createState() => _EditTaskPageState();
}

class _EditTaskPageState extends State<EditTaskPage> {
  final _formKey = GlobalKey<FormState>();
  final _taskNameController = TextEditingController();
  final _notesController = TextEditingController();
  final _attachmentController = TextEditingController();
  final _deadlineController = TextEditingController();

  double _progressValue = 0;
  bool _isLoading = false;
  DateTime? _selectedDateTime;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _taskNameController.text = widget.task.name;
    _notesController.text = widget.task.description ?? '';
    _attachmentController.text = widget.task.attachment ?? '';
    _progressValue = widget.task.progress.toDouble();

    _taskNameController.addListener(_setHasChanges);
    _notesController.addListener(_setHasChanges);
    _attachmentController.addListener(_setHasChanges);
  }

  @override
  void dispose() {
    _taskNameController.removeListener(_setHasChanges);
    _notesController.removeListener(_setHasChanges);
    _attachmentController.removeListener(_setHasChanges);

    _taskNameController.dispose();
    _notesController.dispose();
    _attachmentController.dispose();
    super.dispose();
  }

  void _setHasChanges() {
    if (!_hasChanges) {
      setState(() {
        _hasChanges = true;
      });
    }
  }

  Future<void> _onAddTask() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await context.read<TaskNotifier>().updateTask(
        widget.taskGroupId,
        taskId: widget.task.id,
        name: _taskNameController.text.trim(),
        description: _notesController.text.trim(),
        attachment: _attachmentController.text.trim(),
        progress: _progressValue.toInt(),
        date: _selectedDateTime == null
          ? widget.task.date
          : DateTime(
            _selectedDateTime!.year,
            _selectedDateTime!.month,
            _selectedDateTime!.day
          ),
        time: _selectedDateTime == null
          ? widget.task.time
          : TimeOfDay.fromDateTime(_selectedDateTime!),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Task added successfully'),
            backgroundColor: Colors.green,
          )
        );
        context.pop();
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Colors.red,
          )
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<bool?> _showDiscardConfirmationDialog() async {
    return showDialog<bool>(
      context: context,
      builder: (context) => DiscardConfirmationDialog()
    );
  }

  @override
  Widget build(BuildContext context) {
    DateTime combinedDate = DateTime(
      widget.task.date.year,
      widget.task.date.month,
      widget.task.date.day,
      widget.task.time.hour,
      widget.task.time.minute,
    );

    final String formattedDate = DateFormat('EEE, dd MMM yyyy HH:mm')
        .format(combinedDate);
    _deadlineController.text = formattedDate;

    Color progressColor;
    if (_progressValue < 50) {
      progressColor = Colors.red;
    } else if (_progressValue < 80) {
      progressColor = Colors.yellow;
    } else {
      progressColor = Colors.green;
    }

    return PopScope(
      canPop: !_hasChanges,
      onPopInvoked: (bool didPop) async {
        if (didPop) return;

        final bool shouldPop = await _showDiscardConfirmationDialog() ?? false;
        if (shouldPop == true && context.mounted) {
          context.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Edit Task'),
          centerTitle: true,
          backgroundColor: Colors.white,
        ),
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 16,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildSectionTitle('Task Name', isRequired: true),
                          TextFormField(
                            controller: _taskNameController,
                            style: const TextStyle(
                                fontSize: 14
                            ),
                            decoration: buildInputDecoration('Add Task Name'),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a task name';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 16),

                          buildSectionTitle('Deadline', isRequired: true),
                          TextFormField(
                            controller: _deadlineController,
                            readOnly: true,
                            style: const TextStyle(
                              fontSize: 14,
                            ),
                            decoration: buildInputDecoration(
                              'EEE, dd MMM yyyy - HH:mm',
                              prefixIcon: const Icon(
                                Icons.calendar_today_outlined,
                                size: 20,
                              ),
                            ),
                            onTap: () async {
                              final pickedDateTime = await selectDateTime(context);
                              if (pickedDateTime != null) {
                                setState(() => _selectedDateTime = pickedDateTime);
                                _hasChanges = true;
                              }
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please select a deadline';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 16),

                          buildSectionTitle('Notes'),
                          TextFormField(
                            controller: _notesController,
                            style: const TextStyle(
                              fontSize: 14,
                            ),
                            decoration: buildInputDecoration('').copyWith(
                                alignLabelWithHint: true
                            ),
                            maxLines: 3,
                          ),

                          const SizedBox(height: 16),

                          buildSectionTitle('Attachment'),
                          TextFormField(
                            controller: _attachmentController,
                            decoration: buildInputDecoration('Add link (Drive, Github, etc.)'),
                            keyboardType: TextInputType.url,
                            autovalidateMode: AutovalidateMode.onUserInteraction,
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
                          buildProgressSlider(
                            context,
                            _progressValue,
                            progressColor,
                            (value) {
                              setState(() {
                                _progressValue = value;
                                _hasChanges = true;
                              });
                            }
                          )
                        ],
                      ),
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _onAddTask,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF7B6EF2),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 5,
                        shadowColor: Colors.black26,
                      ),
                      child: _isLoading
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 3
                        ),
                      )
                          : const Text(
                        'Save',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}