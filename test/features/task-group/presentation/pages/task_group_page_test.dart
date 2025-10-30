import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

import 'package:app/core/utils/notifier_state.dart';
import 'package:app/features/task-group/data/models/task_group_model.dart';
import 'package:app/features/task-group/presentation/manager/task_group_notifier.dart';
import 'package:app/features/task-group/presentation/pages/task_group_page.dart';
import 'package:app/features/task-group/presentation/widgets/task_group_card.dart';

class MockTaskGroupNotifier extends Mock implements TaskGroupNotifier {}

void main() {
  late MockTaskGroupNotifier mockNotifier;

  final testGroup = TaskGroup.fromMap({
    'id': 1, 
    'name': 'Test Group', 
    'owner_id': 'uuid-1'}
  );
  
  setUp(() {
    mockNotifier = MockTaskGroupNotifier();

    when(() => mockNotifier.fetchTaskGroups()).thenAnswer((_) async {});
    when(() => mockNotifier.searchGroups(any())).thenAnswer((_) {});
    when(() => mockNotifier.groups).thenReturn([]);
    when(() => mockNotifier.displayedGroups).thenReturn([]);
    when(() => mockNotifier.state).thenReturn(NotifierState.initial);
    when(() => mockNotifier.errorMessage).thenReturn('');

    when(() => mockNotifier.sortBy).thenReturn('date');
    when(() => mockNotifier.isAscending).thenReturn(false);
  });

  Widget createWidgetUnderTest() {
    return ChangeNotifierProvider<TaskGroupNotifier>.value(
      value: mockNotifier,
      child: const MaterialApp(
        home: TaskGroupPage(),
      ),
    );
  }

  testWidgets('Should show CircularProgressIndicator when loading state', (tester) async {
    when(() => mockNotifier.state).thenReturn(NotifierState.loading);
    when(() => mockNotifier.displayedGroups).thenReturn([]);

    await tester.pumpWidget(createWidgetUnderTest());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Should show error message when error state', (tester) async {
    when(() => mockNotifier.state).thenReturn(NotifierState.error);
    when(() => mockNotifier.errorMessage).thenReturn('Koneksi Gagal');

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pump();

    expect(find.textContaining('Koneksi Gagal'), findsOneWidget);
  });

  testWidgets('Should show "Looks empty here" message when no group exist', (tester) async {
    when(() => mockNotifier.state).thenReturn(NotifierState.loaded);
    when(() => mockNotifier.groups).thenReturn([]);
    when(() => mockNotifier.displayedGroups).thenReturn([]);

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pump();

    expect(find.textContaining('Looks empty here'), findsOneWidget);
  });

  testWidgets('Should show "Cant find a group" message when searched group is not exist', (tester) async {
    when(() => mockNotifier.state).thenReturn(NotifierState.loaded);
    when(() => mockNotifier.groups).thenReturn([testGroup]); 
    when(() => mockNotifier.displayedGroups).thenReturn([]);

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pump();

    expect(find.textContaining("Can't find a group"), findsOneWidget);
  });

  testWidgets('Should show ListView when data loaded', (tester) async {
    when(() => mockNotifier.state).thenReturn(NotifierState.loaded);
    when(() => mockNotifier.displayedGroups).thenReturn([testGroup]);

    await tester.pumpWidget(createWidgetUnderTest());
    await tester.pump();

    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(TaskGroupCard), findsOneWidget);
  });
}