import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';
import '../models/task_model.dart';

class TaskService {
  final _headers = {
    'apikey': AppConfig.supabaseAnonKey,
    'Authorization': 'Bearer ${AppConfig.supabaseAnonKey}',
    'Content-Type': 'application/json',
  };

  /// GET ALL TASKS
  Future<List<Task>> getTasks() async {
    final response = await http.get(
      Uri.parse('${AppConfig.supabaseUrl}${AppConfig.taskEndpoint}?select=*'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Task.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data tugas');
    }
  }

  /// PATCH STATUS TASK
  Future<void> updateStatus({
    required int id,
    required bool isDone,
    required String status,
  }) async {
    final response = await http.patch(
      Uri.parse(
          '${AppConfig.supabaseUrl}${AppConfig.taskEndpoint}?id=eq.$id'),
      headers: _headers,
      body: jsonEncode({
        'is_done': isDone,
        'status': status,
      }),
    );

    if (response.statusCode != 204 &&
        response.statusCode != 200) {
      throw Exception('Gagal update status');
    }
  }
}
