import 'package:flutter/material.dart';
import 'package:flutter_project1/data/notifiers.dart';

import 'widgets/navbar_widget.dart' show NavBarWidget;
import 'pages/home_page.dart' show HomePage;
import 'pages/profile_page.dart' show ProfilePage;

List<Widget> pages = [const HomePage(), const ProfilePage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My First App'),
        centerTitle: true,
        elevation: 5,
      ),
      bottomNavigationBar: NavBarWidget(),
      body: ValueListenableBuilder(
        valueListenable: pageIndexNotifier,
        builder: (context, pageNumberValue, child) {
          return pages.elementAt(pageNumberValue);
        },
      ),
    );
  }
}
