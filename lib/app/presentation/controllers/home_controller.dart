import 'package:get/get.dart';

import '../../data/models/task.dart';
import '../../data/providers/notification_service.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';


class HomeController extends GetxController {
  final TaskRepository _taskRepository = Get.find();
  final NotificationService _notificationService = Get.find();
  final tasks = <TaskEntity>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTasks();
  }

  void fetchTasks() async {
    final taskModels = await _taskRepository.getTasks();
    tasks.value = taskModels
        .map((task) => TaskEntity(
              id: task.id,
              title: task.title,
              description: task.description,
              isCompleted: task.isCompleted,
              reminderDateTime: task.reminderDateTime,
            ))
        .toList();
  }

  void addTask(String title, String? description, DateTime? reminderDateTime) async {
    final newTask = Task(title: title, description: description, reminderDateTime: reminderDateTime);
    final id = await _taskRepository.insertTask(newTask);
    if (reminderDateTime != null) {
      print('Scheduling notification for task: $title at $reminderDateTime with id: $id');
      _notificationService.scheduleNotification(
          id, 'Task Reminder', title, reminderDateTime);
    }
    fetchTasks();
  }

  void updateTask(TaskEntity task) async {
    await _taskRepository.updateTask(
      Task(
        id: task.id,
        title: task.title,
        description: task.description,
        isCompleted: task.isCompleted,
        reminderDateTime: task.reminderDateTime,
      ),
    );
    if (task.reminderDateTime != null) {
      print('Updating/rescheduling notification for task: ${task.title} at ${task.reminderDateTime} with id: ${task.id}');
      _notificationService.scheduleNotification(
          task.id!, 'Task Reminder', task.title, task.reminderDateTime!);
    } else {
      print('Cancelling notification for task id: ${task.id}');
      _notificationService.cancelNotification(task.id!);
    }
    fetchTasks();
  }

  void deleteTask(int id) async {
    await _taskRepository.deleteTask(id);
    _notificationService.cancelNotification(id);
    tasks.removeWhere((task) => task.id == id);
  }
}