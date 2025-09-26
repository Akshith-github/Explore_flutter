import 'package:flutter/material.dart';
import 'package:flutter_project1/views/pages/home_page.dart';
import 'package:flutter_project1/views/pages/profile_page.dart';

class PushReplacementPage extends StatefulWidget {
  const PushReplacementPage({super.key});

  @override
  State<PushReplacementPage> createState() => _PushReplacementPageState();
}

class _PushReplacementPageState extends State<PushReplacementPage> {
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
        title: const Text('Push Replacement Page'),
        centerTitle: true,
        elevation: 5,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
        ),
      ),
      body: Center(
        heightFactor: double.infinity,
        child: Text(
          'Push Replaced Page',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
