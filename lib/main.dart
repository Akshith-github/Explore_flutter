import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currIndex = 0;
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
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My First App'),
          centerTitle: true,
          elevation: 5,
        ),
        bottomNavigationBar: NavigationBar(
          destinations: [
            // more than 1 destination
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          ],
          onDestinationSelected: (value) {
            print('value = $value');
            setState(() {
              currIndex = value;
            });
          },
          selectedIndex: currIndex,
        ),
        body: Center(child: Text(currIndex == 0 ? 'Home' : 'Profile')),
      ),
    );
  }
}
