import 'package:flutter/material.dart';
import 'package:flutter_project1/data/constants.dart';
import 'package:flutter_project1/views/pages/activity_page.dart';
import 'package:flutter_project1/views/pages/course_page.dart';
import 'package:flutter_project1/views/widgets/container_widget.dart';
import 'package:flutter_project1/views/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> titles = [
      KContainerTitleValues.basicTitle,
      KContainerTitleValues.advancedTitle,
      KContainerTitleValues.expertTitle,
      KContainerTitleValues.masterTitle,
      KContainerTitleValues.uiTitle,
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        children: [
          SizedBox(height: 10),
          HeroWidget(title: 'Home'),
          SizedBox(height: 10),
          ...List.generate(
            titles.length,
            (index) => ContainerWidget(
              title: titles[index],
              description: "This is the ${titles[index]} card body here",
              nextPageWidget: ActivityPage(),
            ),
          ),
        ],
      ),
    );
  }
}
