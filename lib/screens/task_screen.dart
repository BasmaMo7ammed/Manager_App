import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/task_card.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  // Stores all tasks added by the user
  final List<String> tasks = [];

  // Controls the text input field
  final TextEditingController taskController =
      TextEditingController();

  // Add a new task to the list
  void addTask() {
    final taskTitle = taskController.text.trim();

    // Check if the input is empty
    if (taskTitle.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a task first'),
          backgroundColor: AppColors.danger,
        ),
      );

      return;
    }

    // Add the task and update the UI
    setState(() {
      tasks.add(taskTitle);
    });

    // Clear the input field
    taskController.clear();

    // Hide the keyboard
    FocusScope.of(context).unfocus();

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Task added successfully!'),
        backgroundColor: AppColors.charcoal,
      ),
    );
  }

  // Delete a task using its index
  void deleteTask(int index) {
    final deletedTask = tasks[index];

    setState(() {
      tasks.removeAt(index);
    });

    // Show deletion confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$deletedTask deleted successfully!'),
        backgroundColor: AppColors.charcoal,
      ),
    );
  }

  @override
  void dispose() {
    // Release the controller when the screen is removed
    taskController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'YOUR PRODUCTIVITY',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 11,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'My Tasks',
                          style: TextStyle(
                            color: AppColors.charcoal,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Header icon
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.sand,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.checklist_rounded,
                      color: AppColors.charcoal,
                      size: 28,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Task counter banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.charcoal,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Stay focused.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 6),

                          Text(
                            'One task at a time.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Display total tasks
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        '${tasks.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Input field and Add button
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: taskController,
                      textInputAction: TextInputAction.done,

                      // Add task when pressing Enter
                      onSubmitted: (_) => addTask(),

                      decoration: InputDecoration(
                        hintText: 'What needs to be done?',
                        hintStyle: const TextStyle(
                          color: AppColors.textLight,
                          fontSize: 13,
                        ),
                        filled: true,
                        fillColor: AppColors.white,
                        contentPadding:
                            const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 18,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // Add task button
                  SizedBox(
                    height: 56,
                    width: 56,
                    child: FilledButton(
                      onPressed: () {
                        addTask();
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(16),
                        ),
                      ),
                      child: const Icon(
                        Icons.add_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Tasks section title
              Row(
                children: [
                  const Text(
                    'Today\'s List',
                    style: TextStyle(
                      color: AppColors.charcoal,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  Text(
                    '${tasks.length} tasks',
                    style: const TextStyle(
                      color: AppColors.textLight,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Display tasks using ListView.builder
              Expanded(
                child: tasks.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Empty state illustration
                            Container(
                              padding: const EdgeInsets.all(22),
                              decoration: const BoxDecoration(
                                color: AppColors.sand,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.edit_note_rounded,
                                color: AppColors.primary,
                                size: 42,
                              ),
                            ),

                            const SizedBox(height: 16),

                            const Text(
                              'Nothing on your list yet',
                              style: TextStyle(
                                color: AppColors.charcoal,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            const Text(
                              'Add a task and get started.',
                              style: TextStyle(
                                color: AppColors.textLight,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          return TaskCard(
                            title: tasks[index],
                            onDelete: () {
                              deleteTask(index);
                            },
                          );
                        },
                      ),
              ),

              const SizedBox(height: 12),

              // Footer
              const Center(
                child: Text(
                  'Make today count.',
                  style: TextStyle(
                    color: AppColors.textLight,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
