import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task_model.dart';

class TaskService {
  final SupabaseClient _client = Supabase.instance.client;

  /// Ambil semua task
  Future<List<Task>> fetchTasks() async {
    final response = await _client
        .from('tasks')
        .select()
        .order('priority', ascending: false)
        .order('created_at', ascending: false);

    return (response as List).map((e) => Task.fromMap(e)).toList();
  }

  /// Tambah task baru
  Future<void> addTask({
    required String title,
    String? description,
    required String category,
    required String priority,
    DateTime? deadline,
  }) async {
    await _client.from('tasks').insert({
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'deadline': deadline?.toIso8601String(),
    });
  }

  /// Update task
  Future<void> updateTask(Task task) async {
    await _client
        .from('tasks')
        .update({
          'title': task.title,
          'description': task.description,
          'category': task.category,
          'priority': task.priority,
          'deadline': task.deadline?.toIso8601String(),
          'is_done': task.isDone,
        })
        .eq('id', task.id);
  }

  /// Hapus task
  Future<void> deleteTask(String id) async {
    await _client.from('tasks').delete().eq('id', id);
  }

  /// Toggle selesai / belum
  Future<void> toggleDone(String id, bool value) async {
    await _client.from('tasks').update({'is_done': value}).eq('id', id);
  }
}
