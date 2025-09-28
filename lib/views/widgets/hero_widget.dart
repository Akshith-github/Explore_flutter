import 'package:flutter/material.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Hero(
          tag: 'hero-widget',
          child: AspectRatio(
            aspectRatio: 1920 / 1080,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.asset(
                'assets/images/bg_img1.jpg',
                color: Colors.teal,
                colorBlendMode: BlendMode.hue,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        FittedBox(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
              color: Colors.white60,
              letterSpacing: 50,
              shadows: [
                Shadow(
                  color: Color.fromARGB(255, 134, 126, 126),
                  offset: Offset(5, 10),
                  blurRadius: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
