import 'package:flutter/material.dart';

class NavBarWidget extends StatefulWidget {
  const NavBarWidget({super.key});

  @override
  State<NavBarWidget> createState() => _NavBarWidgetState();
}

class _NavBarWidgetState extends State<NavBarWidget> {
  int currIndex = 0;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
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
        );
  }
}
