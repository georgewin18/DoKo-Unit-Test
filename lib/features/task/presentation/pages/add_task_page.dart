import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:app/features/task/presentation/manager/task_notifier.dart';
import 'package:app/features/task/presentation/widgets/build_dropdown.dart';
import 'package:app/features/task/presentation/widgets/build_input_decoration.dart';
import 'package:app/features/task/presentation/widgets/build_section_title.dart';
import 'package:app/features/task/presentation/widgets/select_datetime.dart';

class AddTaskPage extends StatefulWidget {
  final int taskGroupId;
  const AddTaskPage({super.key, required this.taskGroupId});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final _formKey = GlobalKey<FormState>();
  final _taskNameController = TextEditingController();
  final _notesController = TextEditingController();
  final _attachmentController = TextEditingController();

  DateTime? _selectedDateTime;
  String? _selectedRepeat = "No Repeat";
  bool _isLoading = false;

  @override
  void dispose() {
    _taskNameController.dispose();
    _notesController.dispose();
    _attachmentController.dispose();
    super.dispose();
  }

  Future<void> _onAddTask() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedDateTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a deadline'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final repeatValue = _selectedRepeat == 'No Repeat'
        ? 'none'
        : _selectedRepeat!.toLowerCase();

      await context.read<TaskNotifier>().addTask(
        widget.taskGroupId,
        _taskNameController.text.trim(),
        description: _notesController.text.trim(),
        attachment: _attachmentController.text.trim(),
        deadline: _selectedDateTime,
        repeatInterval: repeatValue,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Task added successfully'),
            backgroundColor: Colors.green,
          )
        );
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

  @override
  Widget build(BuildContext context) {
    final deadlineController = TextEditingController();
    if (_selectedDateTime != null) {
      deadlineController.text = DateFormat('EEE, dd MMM yyyy - HH:mm').format(_selectedDateTime!);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Task'),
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
                          controller: deadlineController,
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

                        buildSectionTitle('Repeat'),
                        buildDropdown(
                          ['No Repeat', 'Weekly', 'Monthly'],
                          _selectedRepeat,
                          (value) => setState(() => _selectedRepeat = value),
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
                          'Add Task',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          )
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}