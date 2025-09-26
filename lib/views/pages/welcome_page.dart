import 'package:flutter/material.dart';
import 'package:flutter_project1/views/widget_tree.dart';
// import 'package:flutter_project1/views/widgets/hero_widget.dart';
import 'package:lottie/lottie.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Stack(
            children: [
              // HeroWidget(),
              Lottie.asset('assets/lotties/Home 3d illustration.json'),
              Center(
                child: Text(
                  '  Welcome Page  ',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    backgroundColor: const Color.fromARGB(179, 23, 14, 14),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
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
    );
  }
}
