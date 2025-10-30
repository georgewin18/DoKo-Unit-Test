import 'package:app/features/task-group/data/models/task_group_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final testMap = {
    'id': 1,
    'name': 'Test Group',
    'owner_id': 'uuid-123',
    'description': 'Deskripsi grup',
    'not_started_count': 1,
    'ongoing_count': 2,
    'completed_count': 3,
    'created_at': '2023-01-01T10:00:00Z',
    'updated_at': '2023-01-02T12:00:00Z',
    'updated_by': 'johndoe',
    'my_role': 'editor',
    'owner_username': 'johndoe',
  };

  test('Should parse Map correctly', () {
    final result = TaskGroup.fromMap(testMap);

    expect(result.id, 1);
    expect(result.name, 'Test Group');
    expect(result.description, 'Deskripsi grup');
    expect(result.notStartedCount, 1);
    expect(result.myRole, 'editor');
    expect(result.ownerUsername, 'johndoe');
    expect(result.createdAt, DateTime.parse('2023-01-01T10:00:00Z'));
  });

  test('Should handle null value and use default value', () {
    final testMapPartial = {
      'id': 2,
      'owner_id': 'uuid-456',
    };

    final result = TaskGroup.fromMap(testMapPartial);

    expect(result.id, 2);
    expect(result.name, '');
    expect(result.description, null);
    expect(result.notStartedCount, 0);
    expect(result.ongoingCount, 0);
    expect(result.completedCount, 0);
    expect(result.createdAt, null);
    expect(result.myRole, 'viewer');
    expect(result.ownerUsername, 'Unknown User');
  });
}