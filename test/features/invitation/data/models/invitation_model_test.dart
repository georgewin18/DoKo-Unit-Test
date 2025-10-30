import 'package:flutter_test/flutter_test.dart';
import 'package:app/features/invitation/data/models/invitation_model.dart';

void main() {
  final testMap = {
    'invitation_id': 'inv-123',
    'group_id': 1,
    'group_name': 'Test Group',
    'invited_by_username': 'johndoe'
  };

  final testInvitation = Invitation(
    invitationId: 'inv-123',
    groupId: 1,
    groupName: 'Test Group',
    invitedByUsername: 'johndoe',
  );

  group('Invitation.fromMap', () {
    test('Should return valid Invitation object', () {
      final result = Invitation.fromMap(testMap);

      expect(result.invitationId, testInvitation.invitationId);
      expect(result.groupId, testInvitation.groupId);
      expect(result.groupName, testInvitation.groupName);
      expect(result.invitedByUsername, testInvitation.invitedByUsername);
    });

    test('Should throw FormatException if "invitation_id" is null', () {
      final invalidMap = Map<String, dynamic>.from(testMap)..remove('invitation_id');

      call() => Invitation.fromMap(invalidMap);

      expect(call, throwsA(isA<FormatException>()));
    }); 

    test('Should throw FormatException if "group_id" is null', () {
      final invalidMap = Map<String, dynamic>.from(testMap)..remove('group_id');

      call() => Invitation.fromMap(invalidMap);

      expect(call, throwsA(isA<FormatException>()));
    });

    test('Should fill groupName with empty string kosong if null', () {
      final partialMap = Map<String, dynamic>.from(testMap)..remove('group_name');

      final result = Invitation.fromMap(partialMap);

      expect(result.groupName, '');
    });
  });
}