import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          TextField(
            controller: nameController,
            onEditingComplete: () {
              setState(() {});
            },
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Enter your name',
              floatingLabelStyle: TextStyle(color: Colors.blue),
            ),
          ),
          SizedBox(height: 20),
          Text(
            '👋 Hello, ${(nameController.text.isNotEmpty) ? nameController.text : "Stranger"}!',
            style: TextStyle(fontSize: 24),
          ),
        ],
      ),
    );
  }
}
