import 'package:flutter/material.dart';

import 'package:app/features/invitation/data/models/invitation_model.dart';

Widget invitationItem({
  required Invitation invitation,
  required VoidCallback declineInvitation,
  required VoidCallback acceptInvitation,
}) {
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.only(top: 8),
    padding: EdgeInsets.only(
        left: 8,
        top: 8,
        bottom: 8
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: Colors.grey.shade300,
      ),
    ),
    child: ListTile(
      title: Text(
        "You're invited to \"${invitation.groupName}\"",
        style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        'From: ${invitation.invitedByUsername}',
        style: TextStyle(
            fontSize: 12
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.red),
            onPressed: declineInvitation,
            tooltip: 'Decline',
          ),
          IconButton(
            icon: const Icon(Icons.check, color: Colors.green),
            onPressed: acceptInvitation,
            tooltip: 'Accept',
          )
        ],
      ),
    ),
  );
}