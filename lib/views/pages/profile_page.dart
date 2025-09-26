import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController nameController = TextEditingController();
  List<bool> favorites = [true, false, false, true];
  List<bool?> languages = [false, true, false, false];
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
          SizedBox(height: 20),
          Text('Select Your Favorites from following :'),
          Center(
            widthFactor: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                  value: favorites.elementAt(0),
                  onChanged: (value) {
                    setState(() {
                      favorites[0] = value!;
                    });
                  },
                ),
                Text('Football'),
                Checkbox(
                  value: favorites.elementAt(1),
                  onChanged: (value) {
                    setState(() {
                      favorites[1] = value!;
                    });
                  },
                ),
                Text('Cricket'),
                Checkbox(
                  value: favorites.elementAt(2),
                  onChanged: (value) {
                    setState(() {
                      favorites[2] = value!;
                    });
                  },
                ),
                Text('Hockey'),
                Checkbox(
                  value: favorites.elementAt(3),
                  onChanged: (value) {
                    setState(() {
                      favorites[3] = value!;
                    });
                  },
                ),
                Text('Tennis'),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Your Favorites are : ${favorites.asMap().entries.where((entry) => entry.value).map((entry) {
              switch (entry.key) {
                case 0:
                  return 'Football';
                case 1:
                  return 'Cricket';
                case 2:
                  return 'Hockey';
                case 3:
                  return 'Tennis';
                default:
                  return '';
              }
            }).join(', ')}',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 20),
          Text('Following is example of CheckboxListTile :'),
          Text('Select your preferred programming language :'),
          CheckboxListTile(
            tristate: true,
            title: Text('Python'),
            subtitle: Text('A high-level programming language'),
            secondary: Icon(Icons.code),
            value: languages.elementAt(0),
            onChanged: (bool? value) {
              setState(() {
                languages[0] = value;
              });
            },
          ),
          CheckboxListTile(
            tristate: true,
            title: Text('JavaScript'),
            subtitle: Text('The language of the web'),
            secondary: Icon(Icons.web),
            value: languages.elementAt(1),
            onChanged: (value) {
              setState(() {
                languages[1] = value!;
              });
            },
          ),
          CheckboxListTile(
            tristate: true,
            title: Text('Dart'),
            subtitle: Text('Optimized for building UIs'),
            secondary: Icon(Icons.phone_android),
            value: languages.elementAt(2),
            onChanged: (value) {
              setState(() {
                languages[2] = value!;
              });
            },
          ),
          CheckboxListTile(
            tristate: true,
            title: Text('C++'),
            subtitle: Text('A general-purpose programming language'),
            secondary: Icon(Icons.computer),
            value: languages.elementAt(3),
            onChanged: (value) {
              setState(() {
                languages[3] = value!;
              });
            },
          ),
          Text(
            'Your languages - preference maps are : ${languages.asMap().entries.where((entry) => true).map((entry) {
              switch (entry.key) {
                case 0:
                  return 'Python (${entry.value == true
                      ? "Preferred"
                      : entry.value == false
                      ? "Not Preferred"
                      : "Neutral"})';
                case 1:
                  return 'JavaScript (${entry.value == true
                      ? "Preferred"
                      : entry.value == false
                      ? "Not Preferred"
                      : "Neutral"})';
                case 2:
                  return 'Dart (${entry.value == true
                      ? "Preferred"
                      : entry.value == false
                      ? "Not Preferred"
                      : "Neutral"})';
                case 3:
                  return 'C++ (${entry.value == true
                      ? "Preferred"
                      : entry.value == false
                      ? "Not Preferred"
                      : "Neutral"})';
                default:
                  return '';
              }
            }).join(', ')}',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
