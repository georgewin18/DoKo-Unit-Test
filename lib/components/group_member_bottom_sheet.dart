import 'package:app/components/group_member_card.dart';
import 'package:flutter/material.dart';

enum MemberStatus { owner, member }

enum MemberRole { viewer, editor }

class Member {
  final String name;
  final String username;
  final MemberStatus status;
  final MemberRole? role;

  const Member({
    required this.name,
    required this.username,
    required this.status,
    required this.role,
  });

  Member copyWith({MemberRole? role}) => Member(
    name: name,
    username: username,
    status: status,
    role: role ?? this.role,
  );
}

Future<void> showGroupMemberBottomSheet(
  BuildContext context, {
  List<Member>? members,
  void Function(String username)? onInvite,
  void Function(Member m)? onRemove,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder:
        (ctx) => DraggableScrollableSheet(
          initialChildSize: 0.40,
          minChildSize: 0.40,
          maxChildSize: 0.90,
          expand: false,
          builder: (context, scrollController) {
            return GroupMemberBottomSheet(
              members:
                  members ??
                  const [
                    Member(
                      name: "You",
                      username: "you",
                      status: MemberStatus.owner,
                      role: MemberRole.editor,
                    ),
                    Member(
                      name: "Kansa Adeneva",
                      username: "kansa",
                      status: MemberStatus.member,
                      role: MemberRole.editor,
                    ),
                    Member(
                      name: "Lintang Arum",
                      username: "lintang",
                      status: MemberStatus.member,
                      role: MemberRole.editor,
                    ),
                    Member(
                      name: "Raihan Ghani",
                      username: "raihan",
                      status: MemberStatus.member,
                      role: MemberRole.viewer,
                    ),
                  ],
              onInvite: onInvite, //backend
              onRemove: onRemove, //backend
              controller: scrollController,
            );
          },
        ),
  );
}

class GroupMemberBottomSheet extends StatefulWidget {
  final List<Member> members;
  final void Function(String username)? onInvite;
  final void Function(Member m)? onRemove;
  final ScrollController? controller;

  const GroupMemberBottomSheet({
    super.key,
    required this.members,
    this.onInvite,
    this.onRemove,
    this.controller,
  });

  @override
  State<GroupMemberBottomSheet> createState() => _GroupMemberBottomSheetState();
}

class _GroupMemberBottomSheetState extends State<GroupMemberBottomSheet> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Invite Members',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: TextField(
                        focusNode: _focus,
                        controller: _controller,
                        style: const TextStyle(fontSize: 12),
                        decoration: InputDecoration(
                          hintText: "username",
                          hintStyle: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE5E7EB)),
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    height: 40,
                    child: ElevatedButton(
                      onPressed: () {
                        /* */
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7B6EF2),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        elevation: 0,
                      ),
                      child: const Text("Invite"),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Group Members',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),

            Expanded(
              child: ListView.builder(
                controller: widget.controller,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 2,
                ),
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: widget.members.length,
                itemBuilder: (context, i) {
                  final m = widget.members[i];
                  return MemberCard(
                    name: m.name,
                    subtitle: _roleText(m),
                    initials: _initials(m.name),
                    isActionable: m.status == MemberStatus.member,
                    role: m.role,
                    onChangeRole: (newRole) {
                      setState(() {
                        //backend
                      });
                    },
                    onRemove: () {
                      setState(() {
                        //backend
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _initials(String fullName) {
  final parts = fullName.trim().split(RegExp(r"\s+"));
  if (parts.isEmpty) return "";
  if (parts.length == 1) return parts.first.characters.first.toUpperCase();
  return (parts.first.characters.first + parts.last.characters.first)
      .toUpperCase();
}

String _roleText(Member m) {
  switch (m.status) {
    case MemberStatus.owner:
      return "Owner";
    case MemberStatus.member:
      return "Member";
  }
}
