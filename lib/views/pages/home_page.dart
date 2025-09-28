import 'package:flutter/material.dart';
import 'package:flutter_project1/data/constants.dart';
import 'package:flutter_project1/views/widgets/container_widget.dart';
import 'package:flutter_project1/views/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        children: [
          HeroWidget(title: 'Home'),
          SizedBox(height: 20),
          Container(
            // color: Colors.red,
            child: const Center(
              child: Text(
                'Home Page',
                style: TextStyle(
                  fontSize: 30,
                  // color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          ContainerWidget(),
          ContainerWidget(),
          ContainerWidget(),
          ContainerWidget(),
          ContainerWidget(),
          ContainerWidget(),
        ],
      ),
    );
  }
}
