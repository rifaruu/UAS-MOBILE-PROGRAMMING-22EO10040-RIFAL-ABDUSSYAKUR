class Task {
  final String id;
  final String title;
  final String? description;
  final String category;
  final String priority;
  final DateTime? deadline;
  final bool isDone;

  Task({
    required this.id,
    required this.title,
    this.description,
    required this.category,
    required this.priority,
    this.deadline,
    required this.isDone,
  });

  Task copyWith({
    String? title,
    String? description,
    String? category,
    String? priority,
    DateTime? deadline,
    bool? isDone,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      deadline: deadline ?? this.deadline,
      isDone: isDone ?? this.isDone,
    );
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      category: map['category'],
      priority: map['priority'],
      deadline: map['deadline'] != null
          ? DateTime.parse(map['deadline'])
          : null,
      isDone: map['is_done'],
    );
  }
}
