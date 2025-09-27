import 'package:flutter/material.dart';
import 'package:flutter_project1/data/notifiers.dart';
import 'package:flutter_project1/views/pages/settings_page.dart';

import 'widgets/navbar_widget.dart' show NavBarWidget;
import 'pages/home_page.dart' show HomePage;
import 'pages/profile_page.dart' show ProfilePage;

List<Widget> pages = [const HomePage(), const ProfilePage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkModeNotifier,
      builder: (context, value, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('My First App'),
            centerTitle: true,
            elevation: 5,
            actions: [
              IconButton(
                onPressed: () {
                  isDarkModeNotifier.value = !isDarkModeNotifier.value;
                },
                icon: (isDarkModeNotifier.value == true)
                    ? const Icon(Icons.light_mode)
                    : const Icon(Icons.dark_mode),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SettingsPage(
                          title: 'Settings Page Passed via Constructor',
                        );
                      },
                    ),
                  );
                },
                icon: const Icon(Icons.settings),
              ),
            ],
          ),
          bottomNavigationBar: NavBarWidget(),
          body: ValueListenableBuilder(
            valueListenable: pageIndexNotifier,
            builder: (context, pageNumberValue, child) {
              return Center(
                child: SingleChildScrollView(
                  child: pages.elementAt(pageNumberValue),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
