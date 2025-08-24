import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';

class ApiService {
  static const String baseUrl = "https://68ab16e2909a5835049db5fc.mockapi.io/api/v1";

  static Future<List<Task>> fetchTasks() async {
    final response = await http.get(Uri.parse("$baseUrl/tasks"));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      print("Datos desde API: $data"); // DEBUG
      return data.map((e) => Task.fromMap(e)).toList();
    } else {
      throw Exception("Error al obtener tareas");
    }
  }

  static Future<void> addTask(Task task) async {
    await http.post(
      Uri.parse("$baseUrl/tasks"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(task.toMap()),
    );
  }

  static Future<void> updateTask(Task task) async {
    await http.put(
      Uri.parse("$baseUrl/tasks/${task.id}"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(task.toMap()),
    );
  }

  static Future<void> deleteTask(int id) async {
    await http.delete(Uri.parse("$baseUrl/tasks/$id"));
  }
  

  
}
