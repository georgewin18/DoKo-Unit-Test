import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';

Widget buildMorePopupOptionMenu(BuildContext context, {
  required PopupMenuItemSelected<String> onSelected,
  required String myRole,
  required String ownerId,
  required String currentUserId,
}) {
  final isOwner = currentUserId == ownerId;
  final isEditor = myRole == 'editor';

  final menuItems = <PopupMenuEntry<String>>[];

  if (isOwner || isEditor) {
    menuItems.add(
      const PopupMenuItem(
        value: 'edit',
        child: Row(
          children: [
            Icon(LucideIcons.pencil),
            SizedBox(width: 8),
            Text('Edit Group'),
          ],
        )
      )
    );
  }

  menuItems.add(
    const PopupMenuItem(
      value: 'members',
      child: Row(
        children: [
          Icon(LucideIcons.users),
          SizedBox(width: 8),
          Text('Members'),
        ],
      ),
    ),
  );

  if (isOwner) {
    menuItems.add(
      const PopupMenuItem(
        value: 'delete',
        child: Row(
          children: [
            Icon(LucideIcons.trash, color: Colors.red),
            SizedBox(width: 8),
            Text('Delete Group', style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }

  return PopupMenuButton(
    icon: const Icon(Icons.more_horiz),
    iconColor: Colors.white,
    onSelected: onSelected,
    itemBuilder: (context) => menuItems,
  );
}