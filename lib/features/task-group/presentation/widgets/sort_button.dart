import 'package:flutter/material.dart';

class SortButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onPressed;

  const SortButton({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isSelected ? const Color(0xFF7B6EF2) : Colors.white;
    final foregroundColor = isSelected ? Colors.white : Colors.black;

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: isSelected
              ? BorderSide.none
              : BorderSide(color: Colors.grey.shade300),
        ),
        elevation: isSelected ? 2 : 0,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Text(text),
      ),
    );
  }
}