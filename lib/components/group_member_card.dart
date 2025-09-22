import 'package:app/components/delete_confirmation_dialog.dart';
import 'package:app/components/group_member_bottom_sheet.dart';
import 'package:flutter/material.dart';

enum _MenuAction { viewer, editor, remove }

class MemberCard extends StatelessWidget {
  const MemberCard({
    super.key,
    required this.name,
    required this.subtitle,
    required this.initials,
    this.isActionable = false,
    this.role,
    this.onChangeRole,
    this.onRemove,
  });

  final String name;
  final String subtitle;
  final String initials;
  final bool isActionable;
  final MemberRole? role;
  final void Function(MemberRole role)? onChangeRole;
  final VoidCallback? onRemove;

  static const kDanger = Color(0xFFFF5A7A);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFFF3F4F6),
            child: Text(
              initials,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF6B7280),
              ),
            ),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),

          if (isActionable && (onRemove != null || onChangeRole != null))
            PopupMenuButton<_MenuAction>(
              color: Colors.white,
              tooltip: 'Change role',
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: Color(0xFFD1D5DB), width: 1),
              ),
              elevation: 0,
              onSelected: (value) async {
                switch (value) {
                  case _MenuAction.viewer:
                    if (onChangeRole != null && role != MemberRole.viewer) {
                      onChangeRole!(MemberRole.viewer);
                    }
                    break;
                  case _MenuAction.editor:
                    if (onChangeRole != null && role != MemberRole.editor) {
                      onChangeRole!(MemberRole.editor);
                    }
                    break;
                  case _MenuAction.remove:
                    final ok = await showDeleteConfirmationDialog(
                      context,
                      itemName: name,
                      noun: 'member',
                      cancelText: 'Cancel',
                      confirmText: 'Remove',
                    );
                    if (ok) {
                      onRemove?.call();
                    }
                    break;
                }
              },
              itemBuilder: (context) {
                final isViewer = role == MemberRole.viewer;
                final isEditor = role == MemberRole.editor;

                return <PopupMenuEntry<_MenuAction>>[
                  PopupMenuItem<_MenuAction>(
                    value: _MenuAction.viewer,
                    child: Row(
                      children: [
                        if (isViewer)
                          const Icon(Icons.check, size: 18)
                        else
                          const SizedBox(width: 18),
                        const SizedBox(width: 8),
                        const Text('Viewer', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ),

                  PopupMenuItem<_MenuAction>(
                    value: _MenuAction.editor,
                    child: Row(
                      children: [
                        if (isEditor)
                          const Icon(Icons.check, size: 18)
                        else
                          const SizedBox(width: 18),
                        const SizedBox(width: 8),
                        const Text('Editor', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ),

                  const PopupMenuDivider(height: 8),
                  PopupMenuItem<_MenuAction>(
                    value: _MenuAction.remove,
                    child: Row(
                      children: const [
                        SizedBox(width: 18),
                        SizedBox(width: 8),
                        Text(
                          'Remove',
                          style: TextStyle(
                            color: Color(0xFFFF5A7A),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ];
              },

              child: _RoleAnchor(label: roleLabelText(role)),
            )
          else
            const SizedBox.shrink(),
        ],
      ),
    );
  }
}

String roleLabelText(MemberRole? role) {
  switch (role) {
    case MemberRole.editor:
      return 'Editor';
    case MemberRole.viewer:
    default:
      return 'Viewer';
  }
}

class _RoleAnchor extends StatelessWidget {
  const _RoleAnchor({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      width: 88,
      padding: const EdgeInsets.symmetric(horizontal: 0),
      decoration: BoxDecoration(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: Colors.black),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.arrow_drop_down, size: 20, color: Colors.black),
        ],
      ),
    );
  }
}
