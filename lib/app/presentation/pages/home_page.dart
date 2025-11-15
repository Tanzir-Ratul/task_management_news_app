import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/task_entity.dart';
import '../controllers/home_controller.dart';
import 'add_edit_task_page.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "My Tasks",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),

      body: Obx(() {
        final activeTasks = controller.tasks
            .where((t) => !t.isCompleted)
            .toList()
          ..sort((a, b) => b.id!.compareTo(a.id!));   // DESC by ID

        final completedTasks = controller.tasks
            .where((t) => t.isCompleted)
            .toList()
          ..sort((a, b) => b.id!.compareTo(a.id!));   // DESC by ID


        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Add Task Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Get.to(() => const AddEditTaskPage()),
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text("Add Task",
                      style:
                      TextStyle(fontSize: 16, color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // ACTIVE TASKS Header
              _sectionHeader(context, "ACTIVE TASKS (${activeTasks.length})"),

              const SizedBox(height: 10),

              // Active Task List
              ...activeTasks.map((task) => _taskCard(context, task, false)),

              const SizedBox(height: 25),

              // COMPLETED TASKS Header
              if (completedTasks.isNotEmpty)
                _sectionHeader(context, "COMPLETED (${completedTasks.length})"),

              const SizedBox(height: 10),

              // Completed Task List
              ...completedTasks.map((task) => _taskCard(context, task, true)),
            ],
          ),
        );
      }),
    );
  }

  // Section Header
  Widget _sectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // Task Card UI
  Widget _taskCard(BuildContext context, TaskEntity task, bool completed) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // CHECKBOX
          Checkbox(
            value: completed,
            onChanged: (value) {
              task.isCompleted = value!;
              controller.updateTask(task);
            },
          ),

          const SizedBox(width: 6),

          // Task Content
          Expanded(
            child: GestureDetector(
              onTap: () => Get.to(() => AddEditTaskPage(task: task)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title + Edit button
                  Row(


                    children: [
                      Expanded(
                        child: Text(
                          task.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            decoration: completed
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20, color: Colors.grey),
                        onPressed: () => Get.to(() => AddEditTaskPage(task: task)),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // Description
                  Text(
                    task.description ?? "No description available",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface.withAlpha((255 * 0.7).round()),
                      decoration: completed
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Date Row
                  Row(
                    children: [
                      Icon(Icons.access_time, size: 18, color: Theme.of(context).colorScheme.onSurfaceVariant),
                      const SizedBox(width: 6),
                      Text(
                        task.reminderDateTime != null
                            ? DateFormat("MMM d • h:mm a").format(task.reminderDateTime!)
                            : "No reminder set",
                        style: TextStyle(
                          fontSize: 13,
                          color: Theme.of(context).colorScheme.onSurface.withAlpha((255 * 0.7).round()),
                          decoration: completed
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
