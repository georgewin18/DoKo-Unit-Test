import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:app/core/utils/notifier_state.dart';
import 'package:app/features/task-group/data/models/task_group_model.dart';
import 'package:app/features/task-group/data/repositories/task_group_repository.dart';
import 'package:app/features/task-group/presentation/manager/task_group_notifier.dart';

class MockTaskGroupRepository extends Mock implements TaskGroupRepository {}

void main() {
  late TaskGroupNotifier notifier;
  late MockTaskGroupRepository mockRepository;

  final testGroupA = TaskGroup.fromMap({
    'id': 1, 
    'name': 'Apple', 
    'owner_id': 'a', 
    'updated_at': '2023-01-01T10:00:00Z'
  });
  final testGroupB = TaskGroup.fromMap({
    'id': 2, 
    'name': 'Banana', 
    'owner_id': 'b', 
    'updated_at': '2023-01-02T10:00:00Z'
  });
  final testGroupC = TaskGroup.fromMap({
    'id': 3, 
    'name': 'Cherry', 
    'owner_id': 'c', 
    'description': 'Sweet apple'
  });
  final testGroupList = [testGroupA, testGroupB, testGroupC];

  setUp(() {
    mockRepository = MockTaskGroupRepository();
    notifier = TaskGroupNotifier(mockRepository);
  });

  test('State awal harus NotifierState.initial', () {
    expect(notifier.state, NotifierState.initial);
    expect(notifier.displayedGroups, isEmpty);
  });

  group('fetchTaskGroups', () {
    test('Should change state to loading, then loaded and fill groups', () async {
      when(() => mockRepository.getTaskGroups()).thenAnswer((_) async => testGroupList);

      final future = notifier.fetchTaskGroups();
      
      expect(notifier.state, NotifierState.loading);
      
      await future;

      expect(notifier.state, NotifierState.loaded);
      expect(notifier.groups, testGroupList);
      expect(notifier.displayedGroups, testGroupList);
    });
  });

  group('Search & Sort', () {
    setUp(() {
      when(() => mockRepository.getTaskGroups()).thenAnswer((_) async => testGroupList);
      notifier.fetchTaskGroups();
    });

    test('searchGroups should filter displayedGroups', () {
      notifier.searchGroups('apple');

      expect(notifier.displayedGroups.length, 2);
      expect(notifier.displayedGroups, contains(testGroupA));
      expect(notifier.displayedGroups, contains(testGroupC));
      expect(notifier.groups.length, 3);
    });

    test('searchGroups with empty query should reset list', () {
      notifier.searchGroups('apple');
      expect(notifier.displayedGroups.length, 2);
      
      notifier.searchGroups('');

      expect(notifier.displayedGroups.length, 3);
    });

    test('setSortCriteria (name) should sort by name', () {
      notifier.setSortCriteria('name');
      
      expect(notifier.sortBy, 'name');
      expect(notifier.isAscending, true);
      expect(notifier.displayedGroups[0].name, 'Apple');
      expect(notifier.displayedGroups[1].name, 'Banana');
      expect(notifier.displayedGroups[2].name, 'Cherry');

      notifier.setSortCriteria('name');

      expect(notifier.isAscending, false);
      expect(notifier.displayedGroups[0].name, 'Cherry');
    });
  });
}