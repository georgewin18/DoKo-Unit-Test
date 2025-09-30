import 'package:flutter/material.dart';

Widget buildTextField({
  required TextEditingController controller,
  String? hintText,
  bool isRequired = false,
  int? maxLines = 1,
  String? Function(String?)? validator,
}) {
  return TextFormField(
    controller: controller,
    style: TextStyle(
      fontSize: 14,
    ),
    decoration: InputDecoration(
      hintText: hintText,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    maxLines: maxLines,
    validator: validator,
  );
}