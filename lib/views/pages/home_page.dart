import 'package:flutter/material.dart';
import 'package:flutter_project1/data/constants.dart';
import 'package:flutter_project1/views/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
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
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('card widget Header', style: KTextStyle.titleTealText),
                    Text(
                      'This is a card widget preview',
                      style: KTextStyle.descriptionText,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
