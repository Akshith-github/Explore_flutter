import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController nameController = TextEditingController();
  List<bool> favorites = [true, false, false, true];
  List<bool> languages = [false, true, false, false];
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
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
            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.all(40.0),
              child: Center(
                widthFactor: double.infinity,
                child: Wrap(
                  spacing: 32,
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Select Your Favorites from following - (Switch components) :',
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: favorites.elementAt(0),
                          onChanged: (bool value) {
                            setState(() {
                              favorites[0] = value;
                            });
                          },
                        ),
                        Text('Football'),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: favorites.elementAt(1),
                          onChanged: (bool value) {
                            setState(() {
                              favorites[1] = value;
                            });
                          },
                        ),
                        Text('Cricket'),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: favorites.elementAt(2),
                          onChanged: (bool value) {
                            setState(() {
                              favorites[2] = value;
                            });
                          },
                        ),
                        Text('Hockey'),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: favorites.elementAt(3),
                          onChanged: (bool value) {
                            setState(() {
                              favorites[3] = value;
                            });
                          },
                        ),
                        Text('Tennis'),
                      ],
                    ),
                    SizedBox(height: 10, width: double.infinity),
                    Text(
                      'Your favorites are : ${favorites.asMap().entries.where((entry) => entry.value).map((entry) {
                        switch (entry.key) {
                          case 0:
                            return "Football";
                          case 1:
                            return "Cricket";
                          case 2:
                            return "Hockey";
                          case 3:
                            return "Tennis";
                          default:
                            return "";
                        }
                      }).join(", ")}',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Center(
                widthFactor: double.infinity,
                child: Wrap(
                  spacing: 10,
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Select Known Languages - (SwitchListTile components) :',
                    ),

                    SwitchListTile(
                      title: Text('English'),
                      value: languages.elementAt(0),
                      onChanged: (bool value) {
                        setState(() {
                          languages[0] = value;
                        });
                      },
                    ),
                    SwitchListTile(
                      title: Text('Spanish'),
                      value: languages.elementAt(1),
                      onChanged: (bool value) {
                        setState(() {
                          languages[1] = value;
                        });
                      },
                    ),
                    SwitchListTile(
                      title: Text('French'),
                      value: languages.elementAt(2),
                      onChanged: (bool value) {
                        setState(() {
                          languages[2] = value;
                        });
                      },
                    ),
                    SwitchListTile(
                      title: Text('German'),
                      value: languages.elementAt(3),
                      onChanged: (bool value) {
                        setState(() {
                          languages[3] = value;
                        });
                      },
                    ),
                    SizedBox(height: 20, width: double.infinity),
                    Text(
                      'You know : ${languages.asMap().entries.where((entry) => entry.value == true).map((entry) {
                        switch (entry.key) {
                          case 0:
                            return "English";
                          case 1:
                            return "Spanish";
                          case 2:
                            return "French";
                          case 3:
                            return "German";
                          default:
                            return "";
                        }
                      }).join(", ")}',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
