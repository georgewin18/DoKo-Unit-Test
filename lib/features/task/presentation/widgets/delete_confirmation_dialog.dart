import 'package:flutter/material.dart';

import 'package:app/features/task/presentation/widgets/build_cancel_confirmation_button.dart';
import 'package:app/features/task/presentation/widgets/build_delete_confirmation_button.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  final String taskName;

  const DeleteConfirmationDialog({super.key, required this.taskName});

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
                'Are you sure you want to delete "$taskName"?',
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