import 'package:flutter/material.dart';

import 'add_task_page.dart';
import 'mark_status_page.dart';
import 'task_detail_page.dart';

void main() {
  runApp(const TodoApp());
}

class Task {
  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
  });

  final String id;
  final String title;
  final String description;
  final String status;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'status': status,
    };
  }

  static Task fromMap(Map<String, dynamic> data) {
    return Task(
      id: data['id'] as String? ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: data['title'] as String? ?? 'Untitled task',
      description: data['description'] as String? ?? 'No description',
      status: data['status'] as String? ?? 'Pending',
    );
  }
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TodoHomePage(),
      routes: {
        '/detail': (context) {
          final taskData = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
          return TaskDetailPage(taskData: taskData);
        },
        '/mark-status': (context) {
          final taskData = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
          return MarkStatusPage(taskData: taskData);
        },
      },
    );
  }
}

class TodoHomePage extends StatefulWidget {
  const TodoHomePage({super.key});

  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

class _TodoHomePageState extends State<TodoHomePage> {
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Buy groceries',
      description: 'Get milk, eggs, and bread',
      status: 'Pending',
    ),
    Task(
      id: '2',
      title: 'Submit report',
      description: 'Send the monthly summary to the manager',
      status: 'Complete',
    ),
  ];

  Future<void> _openAddTask() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTaskPage()),
    );

    if (result is Map<String, dynamic>) {
      setState(() {
        _tasks.add(Task.fromMap(result));
      });
    }
  }

  Future<void> _openTaskDetail(Task task) async {
    await Navigator.pushNamed(context, '/detail', arguments: task.toMap());
  }

  Future<void> _openMarkStatus(Task task) async {
    final result = await Navigator.pushNamed(
      context,
      '/mark-status',
      arguments: task.toMap(),
    );

    if (result is Map<String, dynamic>) {
      setState(() {
        final index = _tasks.indexWhere((item) => item.id == task.id);
        if (index != -1) {
          _tasks[index] = Task.fromMap(result);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _tasks.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final task = _tasks[index];

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(task.description),
                  const SizedBox(height: 12),
                  Text('Status: ${task.status}'),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () => _openTaskDetail(task),
                        child: const Text('Details'),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () => _openMarkStatus(task),
                        child: const Text('Status'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}
