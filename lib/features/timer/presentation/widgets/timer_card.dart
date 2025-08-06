import 'package:flutter/material.dart';

class TimerCard extends StatelessWidget {
  final String description;
  final String project;
  final String task;
  final bool isRunning;

  const TimerCard({
    super.key,
    required this.description,
    required this.project,
    required this.task,
    required this.isRunning,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(description),
        subtitle: Text('$project • $task'),
        trailing: IconButton(
          icon: Icon(isRunning ? Icons.pause : Icons.play_arrow),
          onPressed: () {},
        ),
      ),
    );
  }
}
