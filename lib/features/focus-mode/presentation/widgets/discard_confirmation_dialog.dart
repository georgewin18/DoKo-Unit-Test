import 'package:flutter/material.dart';

import 'package:app/features/focus-mode/presentation/widgets/build_cancel_confirmation_button.dart';
import 'package:app/features/focus-mode/presentation/widgets/build_discard_confirmation_button.dart';

class DiscardConfirmationDialog extends StatelessWidget {
  const DiscardConfirmationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 8,
      backgroundColor: Colors.white, 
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
              child: const Text(
                "Are you sure you want to leave focus mode?",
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
                buildDiscardConfirmationButton(context),
              ],
            )
          ],
        ),
      ),
    );
  }
}