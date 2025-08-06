import 'package:flutter/material.dart';

class CreateTimerScreen extends StatefulWidget {
  const CreateTimerScreen({super.key});

  @override
  State<CreateTimerScreen> createState() => _CreateTimerScreenState();
}

class _CreateTimerScreenState extends State<CreateTimerScreen> {
  final TextEditingController _descriptionController = TextEditingController();
  String? _selectedProject = 'Project A';
  String? _selectedTask = 'Task X';
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Timer')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: _selectedProject,
              decoration: const InputDecoration(labelText: 'Select Project'),
              items: ['Project A', 'Project B']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) => setState(() => _selectedProject = value),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedTask,
              decoration: const InputDecoration(labelText: 'Select Task'),
              items: ['Task X', 'Task Y']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) => setState(() => _selectedTask = value),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Checkbox(
                  value: _isFavorite,
                  onChanged: (val) => setState(() => _isFavorite = val ?? false),
                ),
                const Text("Mark as favorite")
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // Dispatch AddTimer event here
                Navigator.pop(context);
              },
              child: const Text('Create Timer'),
            )
          ],
        ),
      ),
    );
  }
}
