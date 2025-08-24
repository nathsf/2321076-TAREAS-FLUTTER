import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/local_db.dart';
import '../services/api_service.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];
  List<Task> get tasks => _tasks;

  Future<void> loadTasks() async {
    _tasks = await LocalDB.getTasks();
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    await LocalDB.insertTask(task);
    await ApiService.addTask(task);
    await loadTasks();
  }

  Future<void> updateTask(Task task) async {
    await LocalDB.updateTask(task);
    await ApiService.updateTask(task);
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await LocalDB.deleteTask(id);
    await ApiService.deleteTask(id);
    await loadTasks();
  }
}
