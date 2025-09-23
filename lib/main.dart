import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Stateless Widget - static screen
// Material App
// Scaffold

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int currIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // app bar
        appBar: AppBar(
          title: const Text('My First App'),
          centerTitle: true,
          // leading: Icon(Icons.),
          elevation: 5,
          actions: [Text('Next'), Icon(Icons.arrow_forward)],
        ),
        drawer: Drawer(
          child: Column(
            children: [
              SizedBox(
                child: DrawerHeader(child: Text('Drawer Header')),
                height: 70,
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
                // subtitle: Text('Go to home screen'),
                trailing: Icon(Icons.arrow_forward),
                onTap: () {
                  print('Home Clicked');
                },
              ),
            ],
          ),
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
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          // mainAxisAlignment: MainAxisAlignment.start,
          children: [
            FloatingActionButton(
              onPressed: () {
                print("FAB search Clicked");
              },
              child: Icon(Icons.search),
            ),
            SizedBox(height: 10),
            FloatingActionButton(
              onPressed: () {
                print("FAB Add Clicked");
              },
              child: Icon(Icons.add),
            ),
          ],
        ),

        body: Center(child: Text(currIndex == 0 ? 'Home' : 'Profile')),
      ),
    );
  }
}
