class TaskEntity {
  int? id;
  String title;
  String? description;
  bool isCompleted;
  DateTime? reminderDateTime;

  TaskEntity({
    this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    this.reminderDateTime,
  });
}
