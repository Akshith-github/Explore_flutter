import 'package:flutter/material.dart';
import 'package:flutter_project1/views/widget_tree.dart';
// import 'package:flutter_project1/views/widgets/hero_widget.dart';
import 'package:lottie/lottie.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,

          children: [
            Lottie.asset('assets/lotties/Home 3d illustration.json'),
            SizedBox(height: 20),
            Text(
              'Flutter App',
              style: TextStyle(
                fontSize: 70,
                fontWeight: FontWeight.bold,
                letterSpacing: 90,
              ),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return WidgetTree();
                    },
                  ),
                );
              },
              child: Text('Go to Home Page'),
            ),
          ],
        ),
      ),
    );
  }
}
