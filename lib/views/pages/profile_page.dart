import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController nameController = TextEditingController();
  bool? isChecked = false;
  bool isSwitched = false;
  double value = 1.0;
  double? secondaryTrackValue = 5.0;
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
            CheckboxListTile.adaptive(
              tristate: true,
              title: Text('Checkbox List Tile leading'),
              value: isChecked,
              onChanged: (bool? newValue) {
                setState(() {
                  isChecked = newValue;
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),
            CheckboxListTile.adaptive(
              tristate: true,
              title: Text('Checkbox List Tile platform'),
              value: isChecked,
              onChanged: (bool? newValue) {
                setState(() {
                  isChecked = newValue;
                });
              },
              controlAffinity: ListTileControlAffinity.platform,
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
                height: 200,
                color: Colors.white12,
              ),
              onTap: () {
                print('Image tapped');
              },
              onDoubleTap: () {
                print('Image double tapped');
              },
            ),
          ],
        ),
      ),
    );
  }
}
