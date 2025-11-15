

import '../../data/models/task.dart';
import '../../data/providers/database_provider.dart';

class TaskRepository {
  final DatabaseProvider _databaseProvider = DatabaseProvider();

  Future<List<Task>> getTasks() {
    return _databaseProvider.getTasks();
  }

  Future<int> insertTask(Task task) {
    return _databaseProvider.insertTask(task);
  }

  Future<int> updateTask(Task task) {
    return _databaseProvider.updateTask(task);
  }

  Future<int> deleteTask(int id) {
    return _databaseProvider.deleteTask(id);
  }
}
