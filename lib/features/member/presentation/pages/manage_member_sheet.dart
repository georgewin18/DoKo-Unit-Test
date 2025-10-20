import 'package:app/features/member/data/models/group_member_model.dart';
import 'package:app/features/member/presentation/widgets/remove_member_confirmation_dialog.dart';
import 'package:app/injections.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:app/features/member/presentation/manager/member_notifier.dart';

class ManageMemberSheet extends StatefulWidget {
  final int taskGroupId;
  final String ownerId;

  const ManageMemberSheet({
    super.key,
    required this.taskGroupId,
    required this.ownerId,
  });

  @override
  State<ManageMemberSheet> createState() => _ManageMemberSheetState();
}

class _ManageMemberSheetState extends State<ManageMemberSheet> {
  final _usernameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MemberNotifier>().fetchMembers(widget.taskGroupId);
    });
  }

  Future<void> _onRemoveMember(GroupMember member, int groupId) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => RemoveMemberConfirmationDialog(member: member)
    );

    if (confirmed == true && mounted) {
        try {
          await context.read<MemberNotifier>().removeMember(groupId, member.userId);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Removed "${member.username}"'),
                backgroundColor: Colors.green
              ),
            );
            context.read<MemberNotifier>().fetchMembers(groupId);
          }
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Failed to remove member'),
                backgroundColor: Colors.red
              ),
            );
          }
        }
      }
  }

  @override
  Widget build(BuildContext context) {
    final connectivityStatus = context.watch<ConnectivityResult>();
    final currentUserId = getIt<SupabaseClient>().auth.currentUser!.id;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      builder: (_, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 60,
                    height: 5,
                    margin: const EdgeInsets.only(top: 24),
                    decoration: BoxDecoration(
                      color: Color(0xFFB6AFF6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                if (currentUserId == widget.ownerId) ...[
                  Text(
                    'Invite Member',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                          child: TextField(
                            controller: _usernameController,
                            style: TextStyle(
                                fontSize: 14
                            ),
                            decoration: InputDecoration(
                                hintText: "Enter username",
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade300,
                                  )
                                )
                            ),
                          )
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF7B6EF2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: EdgeInsets.symmetric(
                              vertical: 14, horizontal: 20),
                        ),
                        onPressed: () async {
                          final username = _usernameController.text.trim();
                          if (username.isNotEmpty) {
                            try {
                              await context.read<MemberNotifier>().inviteMember(
                                  widget.taskGroupId,
                                  username
                              );
                              _usernameController.clear();
                              Fluttertoast.showToast(
                                msg: "Invitation sent!",
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.TOP,
                                backgroundColor: Colors.green,
                                textColor: Colors.white,
                                fontSize: 14,
                              );
                            } catch (e) {
                              String errorMessage = "Something went wrong!";
                              
                              if (e.toString().toLowerCase().contains('cant found user with the username')) {
                                errorMessage = "Username not found. Please check the username and try again";
                              }

                              Fluttertoast.showToast(
                                msg: errorMessage,
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.TOP,
                                backgroundColor: Colors.red,
                                textColor: Colors.white,
                                fontSize: 14,
                              );
                              debugPrint(e.toString());
                            }
                          }
                        },
                        child: const Text(
                          'Invite',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),
                ],

                Text(
                  'Group Members',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),


                const SizedBox(height: 8),

                Expanded(
                  child: Consumer<MemberNotifier>(
                    builder: (context, notifier, child) {
                      final members = notifier.members;
                      if (members.isEmpty) {
                        return const Center(
                          child: Text(
                            'No members yet',
                            style: TextStyle(
                              color: Colors.grey
                            ),
                          ),
                        );
                      }

                      return ListView.builder(
                        controller: scrollController,
                        itemCount: members.length,
                        itemBuilder: (context, index) {
                          final member = members[index];
                          final isOwner = member.userId == widget.ownerId;

                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: CircleAvatar(
                              child: Text(member.username[0].toUpperCase()),
                            ),
                            title: Text(
                              member.username,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(isOwner ? 'Owner' : 'Member'),
                            trailing: isOwner
                                ? null
                                : currentUserId == widget.ownerId
                                  ? PopupMenuButton<String>(
                                    onSelected: (value) {
                                      if (value == 'viewer' || value == 'editor') {
                                        context.read<MemberNotifier>().updateRole(
                                            widget.taskGroupId, member.userId, value
                                        );
                                      } else if (value == 'remove') {
                                        _onRemoveMember(member, widget.taskGroupId);
                                      }
                                    },
                                    itemBuilder: (context) => [
                                      CheckedPopupMenuItem(
                                        value: 'viewer',
                                        checked: member.role == 'viewer',
                                        child: const Text("Viewer"),
                                      ),
                                      CheckedPopupMenuItem(
                                        value: 'editor',
                                        checked: member.role == 'editor',
                                        child: const Text("Editor"),
                                      ),
                                      PopupMenuDivider(),
                                      const PopupMenuItem(
                                        value: 'remove',
                                        child: Text(
                                          'Remove',
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ),
                                    ],
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          member.role == 'viewer' ? "Viewer" : "Editor",
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.black,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        const Icon(LucideIcons.chevron_down)
                                      ],
                                    ),
                                  )
                                : Text(
                                    member.role == 'viewer' ? 'Viewer ' : 'Editor ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.bold
                                    ),
                                  ),
                          );
                        }
                      );
                    },
                  ),
                )
              ],
            ),
          )  ,
        );
      },
    );
  }
}