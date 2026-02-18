import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weathertodos/presentation/bloc/todo_event.dart';

import 'presentation/pages/dashboard_page.dart';

// Import your Blocs
import 'presentation/bloc/weather_bloc.dart';
import 'presentation/bloc/weather_event.dart';
import 'presentation/bloc/todo_bloc.dart';

// Import your Repositories
import 'data/repositories/weather_repository.dart';
import 'data/repositories/todo_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      // Providing multiple BLoCs at the root level
      providers: [
        BlocProvider<WeatherBloc>(
          create: (context) => WeatherBloc(WeatherRepository())..add(FetchWeather()),
        ),
        BlocProvider<TodoBloc>(
          create: (context) => TodoBloc(TodoRepository())..add(LoadTodosEvent()),
        ),
      ],
      child: MaterialApp(
        title: 'Weather Todo App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true, 
        ),
        home: const DashboardPage(),
      ),
    );
  }
}