import 'package:flutter/material.dart';

class TaskDetailsScreen extends StatelessWidget {
  const TaskDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Task Details'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Details'),
              Tab(text: 'Timesheets'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            TaskDetailsTab(),
            TaskTimesheetsTab(),
          ],
        ),
      ),
    );
  }
}

class TaskDetailsTab extends StatelessWidget {
  const TaskDetailsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text("Deadline: 20 Aug 2025"),
        SizedBox(height: 8),
        Text("Assigned to: You"),
      ],
    );
  }
}

class TaskTimesheetsTab extends StatelessWidget {
  const TaskTimesheetsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, i) {
        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            title: Text("Timer $i"),
            subtitle: const Text("Running timer for task"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.pause)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.stop)),
              ],
            ),
          ),
        );
      },
    );
  }
}
