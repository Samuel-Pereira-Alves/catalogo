import 'package:catalogo_app/controller/movie.dart';
import 'package:catalogo_app/view/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    ProviderScope(child: const MyApp())
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final controller = ControllerMovie();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catalogo App',
      theme: ThemeData(
        colorScheme: ColorScheme.light()             
      ),
      home: const HomeView(),
    );
  }
}