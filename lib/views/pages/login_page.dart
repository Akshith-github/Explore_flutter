import 'package:flutter/material.dart';
import 'package:flutter_project1/views/widget_tree.dart';
import 'package:lottie/lottie.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});
  final String title;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController? controllerEmail;
  TextEditingController? controllerPassword;
  String validEmail = 'admin';
  String validPassword = 'admin';

  @override
  void initState() {
    controllerEmail = TextEditingController(text: validEmail);
    controllerPassword = TextEditingController(text: validPassword);
    print('initState in Login Page');
    super.initState();
  }

  @override
  void dispose() {
    print('dispose in Login Page');
    controllerEmail!.dispose();
    controllerPassword!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double widthScreen = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(centerTitle: true, elevation: 5),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                return FractionallySizedBox(
                  widthFactor: widthScreen < 500 ? 0.9 : 0.4,
                  child: Column(
                    children: [
                      Lottie.asset(
                        'assets/lotties/WelcomeAnimation - 1699325091268.json',
                        height: 400,
                      ),
                      SizedBox(height: 50),
                      TextField(
                        controller: controllerEmail!,
                        onEditingComplete: () {
                          setState(() {});
                        },
                        decoration: InputDecoration(
                          hintText: 'Email',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          labelText: 'Email ID',
                          floatingLabelStyle: TextStyle(color: Colors.blue),
                        ),
                      ),
                      SizedBox(height: 10),
                      TextField(
                        controller: controllerPassword!,
                        onEditingComplete: () {
                          setState(() {});
                        },
                        decoration: InputDecoration(
                          hintText: 'Password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          labelText: 'Password',
                          floatingLabelStyle: TextStyle(color: Colors.blue),
                        ),
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: validateLogin,
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 40),
                        ),
                        child: Text(widget.title + ' width: ${widthScreen.toStringAsFixed(2)}'),
                      ),
                      SizedBox(height: 50),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void validateLogin() {
    String email = controllerEmail!.text;
    String password = controllerPassword!.text;

    if (email == validEmail && password == validPassword) {
      navigateToHomePage();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Invalid Credentials'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color.fromARGB(255, 235, 93, 83),
        ),
      );
    }
  }

  void navigateToHomePage() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) {
          return WidgetTree();
        },
      ),
      (route) => false,
    );
  }
}
