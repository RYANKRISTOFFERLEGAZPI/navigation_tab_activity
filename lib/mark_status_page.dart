import 'package:flutter/material.dart';

class MarkStatusPage extends StatelessWidget {
  const MarkStatusPage({super.key, required this.taskData});

  final Map<String, dynamic> taskData;

  void _updateStatus(BuildContext context, String status) {
    final updatedTask = Map<String, dynamic>.from(taskData);
    updatedTask['status'] = status;
    Navigator.pop(context, updatedTask);
  }

  @override
  Widget build(BuildContext context) {
    final title = taskData['title'] as String? ?? 'Untitled task';
    final currentStatus = taskData['status'] as String? ?? 'Pending';

    return Scaffold(
      appBar: AppBar(title: const Text('Mark Status')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Text('Current status: $currentStatus'),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _updateStatus(context, 'Complete'),
                    child: const Text('Mark Complete'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _updateStatus(context, 'Pending'),
                    child: const Text('Mark Pending'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
