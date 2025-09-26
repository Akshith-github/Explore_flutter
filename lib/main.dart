import 'package:flutter/material.dart';
import 'package:flutter_project1/views/widget_tree.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark, // light/dark mode
          seedColor: Colors.teal, // bg color
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: WidgetTree(),
    );
  }
}
