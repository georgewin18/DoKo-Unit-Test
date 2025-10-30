import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

import 'package:app/core/utils/notifier_state.dart';
import 'package:app/features/invitation/data/models/invitation_model.dart';
import 'package:app/features/invitation/presentation/manager/invitation_notifier.dart';
import 'package:app/features/invitation/presentation/pages/notification_page.dart';

class MockInvitationNotifier extends Mock implements InvitationNotifier {}

void main() {
  late MockInvitationNotifier mockNotifier;

  final testInvitation = Invitation(
    invitationId: 'inv-123',
    groupId: 1,
    groupName: 'Test Group',
    invitedByUsername: 'johndoe',
  );
  final testInvitationList = [testInvitation];

  setUp(() {
    mockNotifier = MockInvitationNotifier();

    registerFallbackValue(NotifierState.initial);
    registerFallbackValue(<Invitation>[]);

    when(() => mockNotifier.fetchMyInvitations()).thenAnswer((_) async {});
  });

  Widget createWidgetUnderTest() {
    return ChangeNotifierProvider<InvitationNotifier>.value(
      value: mockNotifier,
      child: const MaterialApp(home: NotificationPage()),
    );
  }

  void stubNotifierState(NotifierState state, {List<Invitation>? invitations}) {
    when(() => mockNotifier.state).thenReturn(state);
    when(() => mockNotifier.invitations).thenReturn(invitations ?? []);
  }

  testWidgets('Should show CircularProgressIndicator when loading state', (tester) async {
    stubNotifierState(NotifierState.loading);

    await tester.pumpWidget(createWidgetUnderTest());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Should show error message and refresh button when error state', (tester) async {
    stubNotifierState(NotifierState.error);

    await tester.pumpWidget(createWidgetUnderTest());

    expect(find.text('Please check your connection'), findsOneWidget);
    expect(find.text('Refresh'), findsOneWidget);

    await tester.tap(find.text('Refresh'));
    await tester.pump();

    verify(() => mockNotifier.fetchMyInvitations()).called(2);
  });

  testWidgets('Should show "No invitation" message when loaded state but empty list', (tester) async {
    stubNotifierState(NotifierState.loaded, invitations: []);

    await tester.pumpWidget(createWidgetUnderTest());

    expect(find.text('No invitation found'), findsOneWidget);
    expect(find.text('Refresh'), findsOneWidget);
  });

  testWidgets('Should show ListView with InvitationItem when loaded state', (tester) async {
    stubNotifierState(NotifierState.loaded, invitations: testInvitationList);
    
    await tester.pumpWidget(createWidgetUnderTest());

    expect(find.byType(ListView), findsOneWidget);
    expect(
      find.text("You're invited to \"Test Group\""), 
      findsOneWidget,
    );

    expect(
      find.text('From: johndoe'), 
      findsOneWidget,
    );
  });
}