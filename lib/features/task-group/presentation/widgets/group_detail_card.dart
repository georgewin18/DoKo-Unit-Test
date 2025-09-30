import 'package:app/features/task-group/data/models/task_group_model.dart';
import 'package:app/features/task-group/presentation/widgets/build_more_popup_options_menu.dart';
import 'package:flutter/material.dart';

import 'package:app/features/member/data/models/group_member_model.dart';
import 'package:app/features/task-group/presentation/widgets/member_avatar_stack.dart';

class GroupDetailCard extends StatelessWidget {
  final TaskGroup group;
  final List<GroupMember> members;
  final String myRole;
  final String currentUserId;
  final PopupMenuItemSelected<String> onMenuSelected;

  const GroupDetailCard({
    super.key,
    required this.group,
    required this.members,
    required this.myRole,
    required this.currentUserId,
    required this.onMenuSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF7B6EF2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        group.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 4),

                      Text(
                        group.description ?? '',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ]
                ),
              ),

              buildMorePopupOptionMenu(
                context,
                myRole: myRole,
                ownerId: group.ownerId,
                currentUserId: currentUserId,
                onSelected: onMenuSelected
              )
            ],
          ),

          SizedBox(height: 8),

          MemberAvatarStack(members: members),
        ],
      ),
    );
  }
}