import 'package:flutter/material.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'hero-widget',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: Image.asset(
          'assets/images/bg_img1.jpg',
          color: Colors.teal,
          colorBlendMode: BlendMode.hue,
        ),
      ),
    );
  }
}
