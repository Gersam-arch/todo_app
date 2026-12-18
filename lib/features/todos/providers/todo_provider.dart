import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/todo.dart';

class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() => []; // starts as an empty list
  
  void clearCompleted() {
  state = state.where((t) => !t.isCompleted).toList();
  }

  void completeAll() {
  state = [for (final t in state) t.copyWith(isCompleted: true)];
  }

  void addTodo(String title, String? description) {
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: description,
    );
    state = [todo, ...state]; // new item goes at the TOP
  }

  void toggleTodo(String id) {
    state = [
      for (final todo in state)
        if (todo.id == id)
          todo.copyWith(isCompleted: !todo.isCompleted)
        else
          todo,
    ];
  }
}

final todoProvider = NotifierProvider<TodoNotifier, List<Todo>>(
  TodoNotifier.new,
);