import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/theme.dart';
import '../providers/todo_provider.dart';
import '../widgets/expandable_fab.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todoProvider);
    final remaining = todos.where((t) => !t.isCompleted).length;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // LAYER 1: your normal screen content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'My Tasks',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.ink,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        todos.isEmpty
                            ? 'Nothing here yet'
                            : '$remaining of ${todos.length} remaining',
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppTheme.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: todos.isEmpty
                      ? const _EmptyState()
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                          itemCount: todos.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final todo = todos[index];
                            return Material(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(16),
                                onTap: () => context.push('/todo/${todo.id}'),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  child: Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () => ref
                                            .read(todoProvider.notifier)
                                            .toggleTodo(todo.id),
                                        child: AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 200),
                                          width: 26,
                                          height: 26,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: todo.isCompleted
                                                ? AppTheme.ink
                                                : Colors.transparent,
                                            border: Border.all(
                                              color: todo.isCompleted
                                                  ? AppTheme.ink
                                                  : const Color(0xFFCFCFCF),
                                              width: 1.8,
                                            ),
                                          ),
                                          child: todo.isCompleted
                                              ? const Icon(Icons.check,
                                                  size: 16,
                                                  color: Colors.white)
                                              : null,
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              todo.title,
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                color: todo.isCompleted
                                                    ? AppTheme.muted
                                                    : AppTheme.ink,
                                                decoration: todo.isCompleted
                                                    ? TextDecoration.lineThrough
                                                    : null,
                                              ),
                                            ),
                                            if (todo.description != null) ...[
                                              const SizedBox(height: 2),
                                              Text(
                                                todo.description!,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  color: AppTheme.muted,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                      const Icon(Icons.chevron_right,
                                          color: Color(0xFFCFCFCF)),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),

            // LAYER 2: the pen button, floating on top
            ExpandableFab(
              actions: [
                FabAction(
                  icon: Icons.add,
                  label: 'Add task',
                  onTap: () => context.push('/add'),
                ),
                FabAction(
                  icon: Icons.done_all,
                  label: 'Complete all',
                  onTap: () => ref.read(todoProvider.notifier).completeAll(),
                ),
                FabAction(
                  icon: Icons.delete_outline,
                  label: 'Delete completed',
                  destructive: true,
                  onTap: () => ref.read(todoProvider.notifier).clearCompleted(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_outline, size: 56, color: Color(0xFFD5D5D5)),
          SizedBox(height: 12),
          Text(
            'Tap the pen to add your first task',
            style: TextStyle(color: AppTheme.muted, fontSize: 15),
          ),
        ],
      ),
    );
  }
}