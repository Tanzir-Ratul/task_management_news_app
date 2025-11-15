class Task {
  int? id;
  String title;
  String? description;
  bool isCompleted;
  DateTime? reminderDateTime;

  Task({
    this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    this.reminderDateTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted ? 1 : 0,
      'reminderDateTime': reminderDateTime?.toIso8601String(),
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      isCompleted: map['isCompleted'] == 1,
      reminderDateTime: map['reminderDateTime'] != null
          ? DateTime.parse(map['reminderDateTime'])
          : null,
    );
  }
}
