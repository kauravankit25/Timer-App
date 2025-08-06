class TimerEntity {
  final String id;
  final String name;
  final String project;
  final Duration duration;
  final bool isRunning;

  TimerEntity({
    required this.id,
    required this.name,
    required this.duration,
    required this.isRunning,
    required this.project,
  });
}
