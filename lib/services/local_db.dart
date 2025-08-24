import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/task_model.dart';

class LocalDB {
  static Database? _database;

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), "tasks.db");
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE tasks (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            description TEXT,
            dueDate TEXT,
            priority TEXT,
            sSynced INTEGER DEFAULT 0

          )
        ''');
      },
    );
  }

  static Future<Database> get database async {
    _database ??= await _initDB();
    return _database!;
  }

  static Future<int> insertTask(Task task) async {
    final db = await database;
    return await db.insert("tasks", task.toMap());
  }

  static Future<List<Task>> getTasks() async {
    final db = await database;
    final res = await db.query("tasks");
    return res.map((e) => Task.fromMap(e)).toList();
  }

  static Future<int> updateTask(Task task) async {
    final db = await database;
    return await db.update("tasks", task.toMap(),
        where: "id = ?", whereArgs: [task.id]);
  }

  static Future<int> deleteTask(int id) async {
    final db = await database;
    return await db.delete("tasks", where: "id = ?", whereArgs: [id]);
  }
}
