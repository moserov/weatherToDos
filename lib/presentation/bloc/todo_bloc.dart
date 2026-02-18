import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_event.dart';
import 'todo_state.dart';
import '../../domain/models/todo_model.dart';
import '../../data/repositories/todo_repository.dart'; //

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository; // Ensure this line exists

  // The constructor MUST take the repository and pass it to the class variable
  TodoBloc(this.repository) : super(const TodoState()) {
    on<LoadTodosEvent>((event, emit) async {
      final todos = await repository.fetchTodos();
      emit(TodoState(todos: todos));
    });

    // Logic for adding a task
    on<AddTodoEvent>((event, emit) {
      final updatedTodos = List<Todo>.from(state.todos)
        ..add(Todo(task: event.task));
      emit(TodoState(todos: updatedTodos));
    });

    // Logic for checking/unchecking a task
    on<ToggleTodoEvent>((event, emit) {
      // 1. Create a brand new list instance
      final updatedTodos = List<Todo>.from(state.todos);

      // 2. IMPORTANT: Create a brand new Todo instance for the toggled item
      // This ensures the BLoC detects a "real" change
      final oldTodo = updatedTodos[event.index];
      updatedTodos[event.index] = Todo(
        task: oldTodo.task,
        isDone: !oldTodo.isDone,
      );

      // 3. Emit the new state with the new list
      emit(TodoState(todos: updatedTodos));
    });
  }
}
