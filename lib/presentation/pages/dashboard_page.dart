import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_state.dart';
import '../bloc/todo_bloc.dart'; 
import '../bloc/todo_state.dart';
import '../bloc/todo_event.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildWeatherHeader(), 
          Expanded(child: _buildTodoList()), 
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTodoDialog(context), 
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildWeatherHeader() {
    return BlocBuilder<WeatherBloc, WeatherState>(
      builder: (context, state) {
        if (state is WeatherLoading) return const LinearProgressIndicator();
        if (state is WeatherLoaded) {
          return Container(
            padding: const EdgeInsets.fromLTRB(40, 60, 40, 20),
            width: double.infinity,
            color: Colors.blueAccent.withAlpha(200),
            child: Column(
              children: [
                Text(state.weather.city, style: const TextStyle(color: Colors.white, fontSize: 24)),
                Text("${state.weather.temperature}°C", style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
                Text(state.weather.condition, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          );
        }
        return const SizedBox(height: 100);
      },
    );
  }

  // --- Todo List UI ---
  Widget _buildTodoList() {
    return BlocBuilder<TodoBloc, TodoState>(
      builder: (context, state) {
        if (state.todos.isEmpty) {
          return const Center(child: Text("Nothing to do! Enjoy the weather."));
        }
        return ListView.builder(
          itemCount: state.todos.length,
          itemBuilder: (context, index) {
            final todo = state.todos[index];
            return ListTile(
              title: Text(todo.task),
              trailing: Checkbox(
                value: todo.isDone,
                onChanged: (_) {
                  // Dispatch event to toggle status
                  context.read<TodoBloc>().add(ToggleTodoEvent(index));
                },
              ),
            );
          },
        );
      },
    );
  }

  // --- Add Todo Logic ---
  void _showAddTodoDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (diagContext) => AlertDialog(
        title: const Text("New Task"),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(diagContext),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                // Dispatch event to the TodoBloc
                context.read<TodoBloc>().add(AddTodoEvent(controller.text));
                Navigator.pop(diagContext);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }
}