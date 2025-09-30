import 'package:flutter/foundation.dart';

import 'package:app/core/utils/notifier_state.dart';
import 'package:app/features/task-group/data/models/task_group_model.dart';
import 'package:app/features/task-group/data/repositories/task_group_repository.dart';

class TaskGroupNotifier extends ChangeNotifier {
  final TaskGroupRepository _repository;
  TaskGroupNotifier(this._repository);

  NotifierState _state = NotifierState.initial;
  NotifierState get state => _state;

  List<TaskGroup> _groups = [];
  List<TaskGroup> _displayedGroups = [];
  List<TaskGroup> get groups => _groups;
  List<TaskGroup> get displayedGroups => _displayedGroups;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  String _sortBy = 'date';
  bool _isAscending = false;
  String get sortBy => _sortBy;
  bool get isAscending => _isAscending;

  TaskGroup? _selectedGroup;
  TaskGroup? get selectedGroup => _selectedGroup;

  bool _isDetailLoading = false;
  bool get isDetailLoading => _isDetailLoading;

  Future<void> fetchTaskGroups() async {
    _state = NotifierState.loading;
    notifyListeners();
    try {
      _groups = await _repository.getTaskGroups();
      _displayedGroups = List.from(_groups);
      _state = NotifierState.loaded;
    } catch (e) {
      _state = NotifierState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<void> fetchGroupById(int groupId) async {
    _isDetailLoading = true;
    notifyListeners();
    try {
      _selectedGroup = await _repository.getGroupById(groupId);
    } catch (e) {
      _state = NotifierState.error;
      _errorMessage = e.toString();
    } finally {
      _isDetailLoading = false;
      notifyListeners();
    }
  }

  void searchGroups(String query) {
    if (query.isEmpty) {
      _displayedGroups = List.from(_groups);
    } else {
      final queryLower = query.toLowerCase();
      _displayedGroups = _groups.where((group) {
        final nameLower = group.name.toLowerCase();
        final descLower = group.description?.toLowerCase() ?? '';
        return nameLower.contains(queryLower) || descLower.contains(queryLower);
      }).toList();
    }
    _sort();
    notifyListeners();
  }

  void setSortCriteria(String criteria) {
    if (_sortBy == criteria) {
      _isAscending = !_isAscending;
    } else {
      _sortBy = criteria;
      _isAscending = criteria == 'date';
    }
    _sort();
    notifyListeners();
  }

  void _sort() {
    _displayedGroups.sort(
            (a, b) {
          int comparison;
          if (_sortBy == 'name') {
            comparison = a.name.toLowerCase().compareTo(b.name.toLowerCase());
          } else {
            final dateA = a.updatedAt ?? a.createdAt ?? DateTime(1970);
            final dateB = b.updatedAt ?? b.createdAt ?? DateTime(1970);
            comparison = dateA.compareTo(dateB);
          }
          return _isAscending ? comparison : -comparison;
        }
    );
  }

  Future<int> addGroup(String name, String? description) async {
    try {
      final newGroupId = await _repository.createTaskGroup(name, description);
      await fetchTaskGroups();
      return newGroupId;
    } catch (e) {
      debugPrint('Error: $e');
      rethrow;
    }
  }

  Future<void> updateGroup(int id, String name, String? description) async {
    try {
      await _repository.updateTaskGroup(id, name, description);
      await Future.wait([
        fetchTaskGroups()
      ]);
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  Future<void> deleteGroup(int id) async {
    try {
      await _repository.deleteTaskGroup(id);
      await Future.wait([
        fetchTaskGroups()
      ]);
    } catch (e) {
      debugPrint('Error: $e');
    }
  }
}