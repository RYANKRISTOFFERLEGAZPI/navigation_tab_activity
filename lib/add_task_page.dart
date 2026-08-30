import 'package:flutter/material.dart';

class AddTaskPage extends StatelessWidget {
  const AddTaskPage({super.key});

  void _selectTask(BuildContext context, String title) {
    final task = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'title': title,
      'description': 'Quick task: $title',
      'status': 'Pending',
    };

    Navigator.pop(context, task);
  }

  @override
  Widget build(BuildContext context) {
    final presets = ['Buy groceries', 'Submit report', 'Call client'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Task'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: presets
            .map(
              (title) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  onPressed: () => _selectTask(context, title),
                  child: Text(title),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
