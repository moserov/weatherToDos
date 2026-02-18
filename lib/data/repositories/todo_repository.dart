import '../../domain/models/todo_model.dart';

class TodoRepository {
  // Simple empty constructor (default)
  TodoRepository(); 

  Future<List<Todo>> fetchTodos() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      Todo(task: "Uploading to gitub"),
      Todo(task: "Continue building the van"),
    ];
  }
}