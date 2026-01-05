import '../models/task_model.dart';
import '../services/task_service.dart';

class TaskController {
  final _service = TaskService();

  Future<List<Task>> getTasks() {
    return _service.getTasks();
  }
}
