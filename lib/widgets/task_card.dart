import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final VoidCallback onDelete;

  const TaskCard({
    super.key,
    required this.title,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          // Task indicator
          Container(
            width: 5,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          const SizedBox(width: 14),

          // Task title
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.charcoal,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Delete task button
          IconButton(
            onPressed: onDelete,
            tooltip: 'Delete task',
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: AppColors.danger,
            ),
          ),
        ],
      ),
    );
  }
}
