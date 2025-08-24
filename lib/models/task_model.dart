class Task {
  String? id;
  String title;
  String description;
  DateTime dueDate;
  String priority; // "Alta", "Media", "Baja"
  final bool isSynced; 
  Task({
    this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    this.isSynced = false, // por defecto false

  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dueDate': dueDate.toIso8601String(),
      'priority': priority,
      'isSynced': isSynced ? 1 : 0, 
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id']?.toString(),
      title: map['title'],
      description: map['description'],
      dueDate: DateTime.parse(map['dueDate']),
      priority: map['priority'],
      isSynced: map['isSynced'] == 1, // 1 = true, 0 = false

    );
  }
}
