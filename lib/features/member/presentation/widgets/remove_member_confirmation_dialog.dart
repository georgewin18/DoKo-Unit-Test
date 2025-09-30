import 'package:app/features/member/data/models/group_member_model.dart';
import 'package:app/features/member/presentation/widgets/build_cancel_confirmation_button.dart';
import 'package:app/features/member/presentation/widgets/build_remove_member_confirmation_button.dart';
import 'package:flutter/material.dart';



class RemoveMemberConfirmationDialog extends StatelessWidget {
  final GroupMember member;

  const RemoveMemberConfirmationDialog({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 8,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
            vertical: 24,
            horizontal: 16
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              child: Text(
                'Are you sure you want to remove "${member.username}" from your group?',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 20,
                    color: Colors.black
                ),
              ),
            ),

            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildCancelConfirmationButton(context),
                buildRemoveMemberConfirmationButton(context),
              ],
            )
          ],
        ),
      ),
    );
  }
}