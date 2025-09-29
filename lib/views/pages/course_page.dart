import 'package:flutter/material.dart';
import 'package:flutter_project1/data/classes/activity_class.dart';
import 'package:flutter_project1/views/widgets/hero_widget.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  @override
  void initState() {
    getData();
    super.initState();
  }

  Future getData() async {
    // late BoredActivity boredActivity;
    // This example uses the Google Books API to search for books about http.
    // https://developers.google.com/books/docs/overview
    var url = Uri.https('bored-api.appbrewery.com', '/random');

    // Await the http get response, then decode the json-formatted response.
    var response = await http.get(url);
    if (response.statusCode == 200) {
      // If the server did return a 200 OK response,
      // then parse the JSON.
      return BoredActivity.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
      // print(boredActivity.activity);
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load album');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Course Page'),
        centerTitle: true,
        elevation: 5,
      ),
      body: FutureBuilder(
        future: getData(),
        builder: (context, snapshot) {
          Widget widget;
          if (snapshot.connectionState == ConnectionState.waiting) {
            widget = CircularProgressIndicator();
          }
          if (snapshot.hasData) {
            BoredActivity boredActivity = snapshot.data;
            widget = Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: AnimatedCrossFade(
                firstChild: Column(
                  children: [
                    HeroWidget(title: boredActivity.activity),
                    Text(boredActivity.activity),
                    SizedBox(height: 20),
                    SizedBox(height: 20),
                  ],
                ),
                secondChild: Center(
                  child: Image.asset('assets/images/bg_img1.jpg'),
                ),
                crossFadeState: CrossFadeState.showSecond,
                duration: Duration(milliseconds: 3000),
              ),
            );
          } else {
            widget = Center(child: Text('Error'));
          }
          return widget;
        },
      ),
    );
  }
}
