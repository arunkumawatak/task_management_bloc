import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:track_info/core/todo/bloc/todo_bloc.dart';
import 'package:track_info/core/todo/data/todo_repository.dart';
import 'package:track_info/core/todo/ui/todo_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TodoBloc(TodoRepository()),
      child: MaterialApp(
        title: 'Track Info - Todo',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
        debugShowCheckedModeBanner: false,
        home: const HomeScreen(),
      ),
    );
  }
}
