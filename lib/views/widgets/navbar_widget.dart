import 'package:flutter/material.dart';
import 'package:flutter_project1/data/notifiers.dart';

class NavBarWidget extends StatelessWidget {
  const NavBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: pageIndexNotifier,
      builder: (context, pageNumber, child) {
        return NavigationBar(
          destinations: [
            // more than 1 destination
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          ],
          onDestinationSelected: (value) {
            print('value = $value');
              pageIndexNotifier.value = value;
            }
          ,
          selectedIndex: pageNumber,
        );
      },
    );
  }
}
