class TimerModel {
  final String id;
  final String description;
  final String project;
  final String task;
  final bool isFavorite;
  final bool isRunning;
  final bool isCompleted;

  TimerModel({
    required this.id,
    required this.description,
    required this.project,
    required this.task,
    this.isFavorite = false,
    this.isRunning = false,
    this.isCompleted = false,
  });

  TimerModel copyWith({
    String? id,
    String? description,
    String? project,
    String? task,
    bool? isFavorite,
    bool? isRunning,
    bool? isCompleted,
  }) {
    return TimerModel(
      id: id ?? this.id,
      description: description ?? this.description,
      project: project ?? this.project,
      task: task ?? this.task,
      isFavorite: isFavorite ?? this.isFavorite,
      isRunning: isRunning ?? this.isRunning,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
