import 'package:flutter/material.dart';

Future<bool> showDeleteConfirmationDialog(
  BuildContext context, {
  required String itemName,
  String noun = 'item',
  Color cancelColor = const Color(0xFF7E1AD1), // outline & text color Cancel
  Color confirmColor = const Color(0xFFFF5454), // bg color Discard/Delete
  String cancelText = 'Cancel',
  String confirmText = 'Delete',
}) async {
  final ct = confirmText.trim().toLowerCase();
  final question =
      ct == 'delete'
          ? 'Are you sure you want to delete "$itemName"?'
          : ct == 'remove'
          ? 'Are you sure you want to remove "$itemName"?'
          : 'Are you sure you want to ${ct} "$itemName"?';

  final result = await showDialog<bool>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: Colors.white,
        contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        titlePadding: const EdgeInsets.only(top: 16),
        title: null,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              question,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
          ],
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context, false), // Cancel
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: cancelColor, width: 1.5),
                    foregroundColor: cancelColor,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(cancelText),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed:
                      () => Navigator.pop(context, true), // Confirm delete
                  style: ElevatedButton.styleFrom(
                    backgroundColor: confirmColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(confirmText),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );

  return result ?? false;
}
