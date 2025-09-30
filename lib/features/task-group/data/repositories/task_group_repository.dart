import 'package:app/features/task-group/data/models/task_group_model.dart';

abstract class TaskGroupRepository {
  Future<List<TaskGroup>> getTaskGroups();
  Future<TaskGroup> getGroupById(int groupId);
  Future<int> createTaskGroup(String name, String? description);
  Future<void> updateTaskGroup(int id, String name, String? description);
  Future<void> deleteTaskGroup(int id);
}