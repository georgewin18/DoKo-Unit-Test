import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:app/core/utils/notifier_state.dart';
import 'package:app/features/invitation/data/repositories/invitation_repository.dart';
import 'package:app/features/invitation/data/models/invitation_model.dart';
import 'package:app/features/invitation/presentation/manager/invitation_notifier.dart';

class MockInvitationRepository extends Mock implements InvitationRepository {}

void main() {
  late InvitationNotifier notifier;
  late MockInvitationRepository mockRepository;

  setUp(() {
    mockRepository = MockInvitationRepository();
    notifier = InvitationNotifier(mockRepository);
  });

  final testInvitation = Invitation(
    invitationId: 'inv-123',
    groupId: 1,
    groupName: 'Test Group',
    invitedByUsername: 'johndoe',
  );
  final testInvitationList = [testInvitation];
  const testInvitationId = 'inv-123';

  test('Initial state should be NotifierState.initial', () {
    expect(notifier.state, NotifierState.initial);
    expect(notifier.invitations, isEmpty);
  });

  group('fetchMyInvitations', () {
    test('Should change state to loading, then loaded and fill data', () async {
      when(() => mockRepository.getMyPendingInvitations())
          .thenAnswer((_) async => testInvitationList);

      final future = notifier.fetchMyInvitations();

      expect(notifier.state, NotifierState.loading);

      await future;

      expect(notifier.state, NotifierState.loaded);
      expect(notifier.invitations, testInvitationList);
      verify(() => mockRepository.getMyPendingInvitations()).called(1);
    });

    test('Should change state to loading, then error if failed', () async {
      final testException = Exception('Failed');
      when(() => mockRepository.getMyPendingInvitations())
        .thenThrow(testException);

      await notifier.fetchMyInvitations();

      expect(notifier.state, NotifierState.error);
      expect(notifier.errorMessage, testException.toString());
      expect(notifier.invitations, isEmpty);
    });
  });

  group('accept', () {
    test('Should call acceptInvitation and refresh list', () async {
      when(() => mockRepository.acceptInvitation(testInvitationId))
        .thenAnswer((_) async {});
      
      when(() => mockRepository.getMyPendingInvitations())
        .thenAnswer((_) async => <Invitation>[]);

      await notifier.accept(testInvitationId);

      expect(notifier.state, NotifierState.loaded);
      expect(notifier.invitations, isEmpty);

      verify(() => mockRepository.acceptInvitation(testInvitationId)).called(1);
      verify(() => mockRepository.getMyPendingInvitations()).called(1);
    });

    test('Should refresh list even if acceptInvitation failed', () async {
      final tException = Exception('Failed to accept');
      when(() => mockRepository.acceptInvitation(testInvitationId))
        .thenThrow(tException);
      when(() => mockRepository.getMyPendingInvitations())
        .thenAnswer((_) async => testInvitationList);

      await notifier.accept(testInvitationId);

      expect(notifier.state, NotifierState.loaded);
      expect(notifier.invitations, testInvitationList);

      verify(() => mockRepository.acceptInvitation(testInvitationId)).called(1);
      verify(() => mockRepository.getMyPendingInvitations()).called(1);
    });
  });

  group('decline', () {
    test('Should call declineInvitation and refresh list', () async {
      when(() => mockRepository.declineInvitation(testInvitationId))
        .thenAnswer((_) async {});
      
      when(() => mockRepository.getMyPendingInvitations())
        .thenAnswer((_) async => <Invitation>[]);

      await notifier.decline(testInvitationId);

      expect(notifier.state, NotifierState.loaded);
      expect(notifier.invitations, isEmpty);

      verify(() => mockRepository.declineInvitation(testInvitationId)).called(1);
      verify(() => mockRepository.getMyPendingInvitations()).called(1);
    });

    test('Should refresh list even if declineInvitation failed', () async {
      final tException = Exception('Failed to accept');
      when(() => mockRepository.declineInvitation(testInvitationId))
        .thenThrow(tException);
      when(() => mockRepository.getMyPendingInvitations())
        .thenAnswer((_) async => testInvitationList);

      await notifier.decline(testInvitationId);

      expect(notifier.state, NotifierState.loaded);
      expect(notifier.invitations, testInvitationList);
      
      verify(() => mockRepository.declineInvitation(testInvitationId)).called(1);
      verify(() => mockRepository.getMyPendingInvitations()).called(1);
    });
  });
}