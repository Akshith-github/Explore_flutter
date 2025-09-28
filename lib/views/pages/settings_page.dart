import 'package:flutter/material.dart';
import 'package:flutter_project1/views/pages/expanded__flexible_page.dart';
import 'package:flutter_project1/views/pages/push_replacement_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.title});
  final String title;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController nameController = TextEditingController();
  bool? isChecked = false;
  bool isSwitched = false;
  double value = 1.0;
  String? dropdownValue;
  double? secondaryTrackValue = 5.0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(widget.title),
        centerTitle: true,
        elevation: 5,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return PushReplacementPage();
                  },
                ),
              );
            },
            icon: Icon(Icons.palette),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Divider(
                height: 20,
                thickness: 2,
                color: Colors.teal,
                endIndent: 20,
                indent: 80,
              ),
              Wrap(
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('This is a snackbar'),
                          duration: Duration(seconds: 2),
                          action: SnackBarAction(
                            label: 'Undo',
                            onPressed: () {
                              print('Undo action pressed');
                            },
                          ),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    child: Text('Show Snackbar'),
                  ),
                  SizedBox(
                    height: 40,
                    child: VerticalDivider(
                      thickness: 5,
                      color: Colors.teal,
                      radius: BorderRadiusGeometry.all(Radius.circular(10)),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AboutDialog(
                            applicationName: 'My First App',
                            applicationVersion: '1.0.0',
                            applicationIcon: Icon(
                              Icons.flutter_dash,
                              size: 50,
                              color: Colors.blue,
                            ),
                            applicationLegalese: '© 2024 My Company',
                            children: [
                              Text(
                                'This is a simple Flutter application demonstrating various widgets and functionalities.',
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Text('About Dialog'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text('Alert Dialog Title'),
                            content: Text(
                              'This is the content of the alert dialog.',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text('Cancel'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text('OK'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Text('Alert Dialog'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return ExpandedFlexiblePage();
                          },
                        ),
                      );
                    },
                    child: Text('Show Expanded & Flexible'),
                  ),
                ],
              ),
              Divider(),
              Text(
                'Dropdown Button',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              DropdownButton(
                icon: Icon(Icons.arrow_drop_down),
                iconSize: 30,
                hint: Text('Select Item'),
                value: dropdownValue,
                isExpanded: true,
                items: [
                  DropdownMenuItem(value: '1', child: Text('Item 1')),
                  DropdownMenuItem(value: '2', child: Text('Item 2')),
                  DropdownMenuItem(value: '3', child: Text('Item 3')),
                ],
                onChanged: (String? newValue) {
                  print(newValue);
                  setState(() {
                    dropdownValue = newValue;
                  });
                },
              ),
              Divider(),
              Text(
                'Text field Input',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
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
              Divider(),

              CheckboxListTile.adaptive(
                tristate: true,
                title: Text('Checkbox List Tile default'),
                value: isChecked,
                onChanged: (bool? newValue) {
                  setState(() {
                    isChecked = newValue;
                  });
                },
              ),
              Divider(),
              Checkbox.adaptive(
                tristate: true,
                value: isChecked,
                onChanged: (bool? newValue) {
                  setState(() {
                    isChecked = newValue;
                  });
                },
              ),
              Divider(),
              SwitchListTile.adaptive(
                title: Text('Switch List Tile'),
                value: isSwitched,
                onChanged: (bool newValue) {
                  setState(() {
                    isSwitched = newValue;
                  });
                },
                secondary: Icon(Icons.light_mode),
                // activeColor: Colors.blue,
              ),
              Divider(),
              Switch.adaptive(
                value: isSwitched,
                onChanged: (bool newValue) {
                  setState(() {
                    isSwitched = newValue;
                  });
                },
              ),
              Divider(),
              Row(
                children: [
                  Text('Slider: '),
                  Expanded(
                    child: Slider(
                      value: value,
                      secondaryTrackValue: secondaryTrackValue,
                      min: 1.0,
                      max: 10.0,
                      divisions: 9,
                      label: (value * 10).toString(),
                      onChanged: (double newValue) {
                        setState(() {
                          value = newValue;
                        });
                      },
                    ),
                  ),
                ],
              ),
              Divider(),
              Text(
                'Gesture Detector Example',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                'Tap the image to increase its width by 20 pixels. Double tap to reset.',
              ),
              InkWell(
                splashColor: Colors.blue,
                child: Container(
                  width: double.infinity,
                  height: 20,
                  color: Colors.white12,
                ),
                onTap: () {
                  print('Image tapped');
                },
                onDoubleTap: () {
                  print('Image double tapped');
                },
              ),
              Divider(),
              Text(
                'Buttons Demo',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.all(32.0),
                child: Wrap(
                  spacing: 10,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      child: Text('Elevated Button'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {},
                      label: Text('Add'),
                      icon: Icon(Icons.add),
                      iconAlignment: IconAlignment.start,
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        textStyle: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      child: Text('Modified Elevated Button'),
                    ),
                    OutlinedButton(
                      onPressed: () {},
                      child: Text('Outlined Button'),
                    ),
                    TextButton(onPressed: () {}, child: Text('Text Button')),
                    FilledButton(
                      onPressed: () {},
                      child: Text('Filled Button'),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.thumb_up, semanticLabel: 'Like'),
                    ),
                    CloseButton(),
                    BackButton(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
