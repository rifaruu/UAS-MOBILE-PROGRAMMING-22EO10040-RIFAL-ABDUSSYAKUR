import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';

class TaskProvider extends ChangeNotifier {
  final TaskService _service = TaskService();

  List<Task> _tasks = [];
  bool _isLoading = false;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;

  /// Ambil semua task dari Supabase
  Future<void> loadTasks() async {
    _isLoading = true;
    notifyListeners();

    _tasks = await _service.fetchTasks();

    _isLoading = false;
    notifyListeners();
  }

  /// Tambah task
  Future<void> addTask({
    required String title,
    String? description,
    required String category,
    required String priority,
    DateTime? deadline,
  }) async {
    await _service.addTask(
      title: title,
      description: description,
      category: category,
      priority: priority,
      deadline: deadline,
    );

    await loadTasks();
  }

  /// Update task
  Future<void> updateTask(Task task) async {
    await _service.updateTask(task);
    await loadTasks();
  }

  /// Hapus task
  Future<void> deleteTask(String id) async {
    await _service.deleteTask(id);
    await loadTasks();
  }

  /// Toggle selesai / belum
  Future<void> toggleDone(Task task) async {
    await _service.toggleDone(task.id, !task.isDone);
    await loadTasks();
  }
}
