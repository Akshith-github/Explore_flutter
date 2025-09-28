import 'package:flutter/material.dart';

class ExpandedFlexiblePage extends StatelessWidget {
  const ExpandedFlexiblePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expanded & Flexible'),
        centerTitle: true,
        elevation: 5,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text('Expanded & Flexible'),
            Divider(),
            Row(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.blue,
                    height: 100,
                    // width: 100,
                  ),
                ),
                Expanded(
                  child: Container(
                    color: Colors.red,
                    height: 100,
                    // width: 100,
                  ),
                ),
              ],
            ),
            Divider(),
            Row(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.blue,
                    height: 100,
                    // width: 100,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.red,
                    height: 100,
                    // width: 100,
                  ),
                ),
              ],
            ),
            Divider(),
            Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Container(
                    color: Colors.blue,
                    height: 100,
                    // width: 100,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.red,
                    height: 100,
                    // width: 100,
                  ),
                ),
              ],
            ),
            Divider(),
            Row(
              children: [
                Flexible(
                  flex: 4,
                  child: Container(
                    color: Colors.blue,
                    height: 100,
                    // width: 100,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.red,
                    height: 100,
                    // width: 100,
                  ),
                ),
              ],
            ),
            Divider(),
            Row(
              children: [
                Flexible(
                  flex: 4,
                  child: Container(
                    color: Colors.blue,
                    height: 100,
                    // width: 100,
                    child: Text(
                      'This is a very long text that will demonstrate how Flexible works in a Row layout. The text should wrap and take up available space without overflowing.',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.red,
                    height: 100,
                    // width: 100,
                  ),
                ),
              ],
            ),
            Divider(),
            Row(
              children: [
                Flexible(
                  flex: 4,
                  child: Container(
                    color: Colors.blue,
                    height: 100,
                    // width: 100,
                    child: Text(
                      'This is a very ',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.red,
                    height: 100,
                    // width: 100,
                  ),
                ),
              ],
            ),
            Divider(),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.red,
                    height: 100,
                    // width: 100,
                  ),
                ),
                Flexible(
                  flex: 4,
                  child: Container(
                    color: Colors.blue,
                    height: 100,
                    // width: 100,
                    child: Text(
                      'This is a very ',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            Divider(),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.red,
                    height: 100,
                    // width: 100,
                    child: Text('very ', style: TextStyle(color: Colors.white)),
                  ),
                ),
                Flexible(
                  flex: 4,
                  child: Container(
                    color: Colors.blue,
                    height: 100,

                    // width: 100,
                  ),
                ),
              ],
            ),
            Divider(),
            Row(
              children: [
                Container(color: Colors.amber, height: 100, width: 100),
                Expanded(
                  child: Container(
                    color: Colors.blue,
                    height: 100,
                    // width: 100,
                  ),
                ),
                Container(color: Colors.red, height: 100, width: 100),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
