import 'package:app/core/utils/notifier_state.dart';
import 'package:app/features/task-group/presentation/manager/task_group_notifier.dart';
import 'package:app/features/task-group/presentation/widgets/build_page_header.dart';
import 'package:app/features/task-group/presentation/widgets/task_group_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class TaskGroupPage extends StatefulWidget {
  const TaskGroupPage({super.key});

  @override
  State<TaskGroupPage> createState() => _TaskGroupPageState();
}

class _TaskGroupPageState extends State<TaskGroupPage> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TaskGroupNotifier>().fetchTaskGroups();
    });
    _searchController.addListener(() {
      context.read<TaskGroupNotifier>().searchGroups(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskGroupNotifier>(
      builder: (context, notifier, child) {
        return Scaffold(
          backgroundColor: const Color(0xFFFAFAFA),
          body: Column(
            children: [
              buildPageHeader(context, notifier,
                searchController: _searchController,
              ),
              Expanded(
                  child: _buildBody(context, notifier)
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => context.push('/create-group'),
            backgroundColor: const Color(0xFF7B6EF2),
            child: const Icon(Icons.add, color: Colors.white),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, TaskGroupNotifier notifier) {
    if (notifier.state == NotifierState.loading && notifier.displayedGroups.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (notifier.state == NotifierState.error) {
      return Center(child: Text(
        'Failed fetching groups: ${notifier.errorMessage}',
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey,
        ),
        textAlign: TextAlign.center,
      ));
    }
    if (notifier.displayedGroups.isEmpty && notifier.groups.isEmpty) {
      return const Center(child: Text(
        "Looks empty here. Start by creating your first group!",
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey,
        ),
        textAlign: TextAlign.center,
      ));
    } else if (notifier.displayedGroups.isEmpty && notifier.groups.isNotEmpty) {
      return const Center(child: Text(
        "Can't find a group with that name...\nLet's try another one!",
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey,
        ),
        textAlign: TextAlign.center,
      ));
    }

    return RefreshIndicator(
      onRefresh: () => notifier.fetchTaskGroups(),
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 48),
        itemCount: notifier.displayedGroups.length,
        itemBuilder: (context, index) {
          final group = notifier.displayedGroups[index];
          return GestureDetector(
            onTap: () {
              context.push(
                '/groups/${group.id}',
                extra: group,
              );
            },
            child: TaskGroupCard(taskGroup: group),
          );
        },
      ),
    );
  }
}

