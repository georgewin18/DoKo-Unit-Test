import 'package:flutter/material.dart';

import 'package:app/features/task/presentation/widgets/build_input_decoration.dart';

Widget buildDropdown(
    List<String> items,
    String? selectedValue,
    ValueChanged<String?> onChanged
    ) {
  return DropdownButtonFormField<String>(
    value: selectedValue,
    items: items.map((String value) {
      return DropdownMenuItem<String>(
        value: value,
        child: Text(
          value,
          style: const TextStyle(
            fontSize: 14,
          ),
        ),
      );
    }).toList(),
    onChanged: onChanged,
    decoration: buildInputDecoration('').copyWith(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
    ),
  );
}