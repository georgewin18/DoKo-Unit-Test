import 'package:flutter/material.dart';

import 'package:app/features/task-group/presentation/manager/task_group_notifier.dart';
import 'package:app/features/task-group/presentation/widgets/sort_button.dart';

Widget buildPageHeader(BuildContext context, TaskGroupNotifier notifier, {
  required TextEditingController searchController,
}) {
  final String currentSortBy = notifier.sortBy;
  final bool isAscending = notifier.isAscending;

  return Container(
    padding: const EdgeInsets.fromLTRB(24, 60, 24, 8),
    child: Column(
      children: [
        const Text(
          'Task Groups',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),

        TextField(
          controller: searchController,
          style: TextStyle(
            fontSize: 14,
          ),
          decoration: InputDecoration(
            hintText: 'Search group...',
            prefixIcon: const Icon(Icons.search, color: Colors.grey),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 4,
            ),
          ),
        ),
        const SizedBox(height: 8),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Sort by',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            Row(
              children: [
                SortButton(
                  text: 'Name',
                  isSelected: currentSortBy == 'name',
                  onPressed: () => notifier.setSortCriteria('name'),
                ),
                const SizedBox(width: 12),
                SortButton(
                  text: 'Date',
                  isSelected: currentSortBy == 'date',
                  onPressed: () => notifier.setSortCriteria('date'),
                )
              ],
            ),
            GestureDetector(
              onTap: () => notifier.setSortCriteria(currentSortBy),
              child: SizedBox(
                child: Icon(
                    isAscending ? Icons.arrow_upward : Icons.arrow_downward
                ),
              ),
            )
          ],
        )
      ],
    ),
  );
}