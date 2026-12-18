import '../../../app/theme.dart';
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
  appBar: AppBar(),
  body: SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: todo.isCompleted ? AppTheme.ink : Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              todo.isCompleted ? 'Completed' : 'In progress',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: todo.isCompleted ? Colors.white : AppTheme.muted,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            todo.title,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w700,
              color: AppTheme.ink,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            (todo.description == null || todo.description!.isEmpty)
                ? 'No description provided.'
                : todo.description!,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              color: Color(0xFF555555),
            ),
          ),
        ],
      ),
    ),
  ),
);
  }
}