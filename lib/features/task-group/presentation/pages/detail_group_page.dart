import 'package:app/features/member/presentation/pages/manage_member_sheet.dart';
import 'package:app/features/task-group/data/models/task_group_model.dart';
import 'package:app/features/task-group/presentation/manager/task_group_notifier.dart';
import 'package:app/features/task-group/presentation/widgets/delete_group_confirmation_dialog.dart';
import 'package:app/injections.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:app/core/utils/is_same_date.dart';
import 'package:app/core/utils/notifier_state.dart';
import 'package:app/features/member/presentation/manager/member_notifier.dart';
import 'package:app/features/task-group/presentation/widgets/expandable_calendar.dart';
import 'package:app/features/task-group/presentation/widgets/group_detail_card.dart';
import 'package:app/features/task-group/presentation/widgets/task_list.dart';
import 'package:app/features/task/presentation/manager/task_notifier.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DetailGroupPage extends StatefulWidget {
  final TaskGroup group;

  const DetailGroupPage({
    super.key,
    required this.group,
  });

  @override
  State<DetailGroupPage> createState() => _DetailGroupPageState();
}

class _DetailGroupPageState extends State<DetailGroupPage> {
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TaskNotifier>().fetchTasks(widget.group.id);
      context.read<MemberNotifier>().fetchMembers(widget.group.id);
    });
  }

  void _onDateSelected(DateTime selectedDate) {
    setState(() {
      _selectedDate = selectedDate;
    });
  }

  Future<void> _onDeleteGroup(TaskGroup group) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => DeleteGroupConfirmationDialog(groupName: group.name)
    );

    if (confirmed == true && mounted) {
      try {
        await context.read<TaskGroupNotifier>().deleteGroup(group.id);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('"${group.name}" deleted successfully'),
              backgroundColor: Colors.green
            ),
          );
          context.go('/groups');
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to delete group'),
              backgroundColor: Colors.red
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = getIt<SupabaseClient>().auth.currentUser!.id;

    return Consumer3<TaskGroupNotifier, TaskNotifier, MemberNotifier>(
      builder: (context, taskGroupNotifier, taskNotifier, memberNotifier, child) {
        final freshGroup = taskGroupNotifier.groups.firstWhere(
          (group) => group.id == widget.group.id,
          orElse: () => widget.group,
        );

        final bool isLoading =
          taskNotifier.state == NotifierState.loading ||
            memberNotifier.state == NotifierState.loading;

        final allTasks = taskNotifier.tasks;
        final members = memberNotifier.members;
        final myRole = taskNotifier.myRole;

        final filteredTasks = allTasks.where((task) {
          return isSameDay(task.date, _selectedDate);
        }).toList();

        return Scaffold(
          appBar: AppBar(
            title: Text(
              'Detail Group',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8
                ),
                child: isLoading && allTasks.isEmpty
                    ? const Center(
                  child: CircularProgressIndicator(),
                )
                    : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GroupDetailCard(
                      group: freshGroup,
                      members: members,
                      myRole: myRole!,
                      currentUserId: currentUserId,
                      onMenuSelected: (value) {
                        if (value == 'edit') {
                          context.push('/groups/${freshGroup.id}/edit-group');
                        } else if (value == 'members') {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (context) {
                              return ManageMemberSheet(
                                taskGroupId: freshGroup.id,
                                ownerId: freshGroup.ownerId,
                              );
                            }
                          );
                        } else if (value == 'delete') {
                          _onDeleteGroup(freshGroup);
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    ExpandableCalendar(
                      tasks: allTasks,
                      selectedDate: _selectedDate,
                      onDateSelected: _onDateSelected,
                    ),
                    // const SizedBox(height: 16),
                    Expanded(
                      child: TaskList(tasks: filteredTasks, myRole: myRole ?? 'viewer'),
                    ),
                  ],
                )
            ),
          ),
          floatingActionButton: (myRole == 'editor')
              ? Transform.translate(
            offset: const Offset(-9, -20),
            child: FloatingActionButton(
              onPressed: () {
                context.push('/groups/${freshGroup.id}/add-task');
              },
              backgroundColor: Color(0xFF7B6EF2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.add,
                color: Colors.white,
              ),
            ),
          )
              : null,
        );
      },
    );
  }
}