abstract class TodoEvent {}

class LoadTodosEvent extends TodoEvent {} // <--- ADD THIS LINE

class AddTodoEvent extends TodoEvent {
  final String task;
  AddTodoEvent(this.task);
}

class ToggleTodoEvent extends TodoEvent {
  final int index;
  ToggleTodoEvent(this.index);
}