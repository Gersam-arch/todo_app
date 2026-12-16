import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/todo_provider.dart';

class TodoDetailsScreen extends ConsumerWidget {
  final String todoId;
  const TodoDetailsScreen({super.key, required this.todoId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todoProvider);
    final matches = todos.where((t) => t.id == todoId);

    if (matches.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: const Center(child: Text('To-do not found')),
      );
    }

    final todo = matches.first;

    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(todo.title,
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(todo.isCompleted ? 'Completed ✅' : 'Not completed'),
            const SizedBox(height: 16),
            Text(
              (todo.description == null || todo.description!.isEmpty)
                  ? 'No description provided.'
                  : todo.description!,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}