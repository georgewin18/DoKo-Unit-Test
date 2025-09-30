import 'package:app/features/task-group/presentation/widgets/build_cancel_confirmation_button.dart';
import 'package:app/features/task-group/presentation/widgets/build_delete_confirmation_button.dart';
import 'package:flutter/material.dart';

class DeleteGroupConfirmationDialog extends StatelessWidget {
  final String groupName;

  const DeleteGroupConfirmationDialog({super.key, required this.groupName});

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
                'Are you sure you want to delete "$groupName" group?',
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
                buildDeleteConfirmationButton(context),
              ],
            )
          ],
        ),
      ),
    );
  }
}