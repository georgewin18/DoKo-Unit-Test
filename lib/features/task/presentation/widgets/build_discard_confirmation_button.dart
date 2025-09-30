import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

Widget buildDiscardConfirmationButton(BuildContext context) {
  return ElevatedButton(
    onPressed: () {
      context.pop(true);
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFF7B6EF2),
      padding: const EdgeInsets.symmetric(
          horizontal: 32,
          vertical: 12
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 0,
    ),
    child: const Text(
      "Discard",
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  );
}