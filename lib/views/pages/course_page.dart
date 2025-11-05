import 'package:flutter/material.dart';
import 'package:flutter_application_2/data/classes/activity_class.dart';
import 'package:flutter_application_2/widgets/hero_widget.dart';
// import 'dart:convert' as convert;
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Activity> fetchActivity() async {
  var url = Uri.https('bored-api.appbrewery.com', '/random', {'q': '{http}'});

  var response = await http.get(url);

  if (response.statusCode == 200) {
    // If the server did return a 200 OK response,
    // then parse the JSON.
    return Activity.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  } else {
    // If the server did not return a 200 OK response,
    // then throw an exception.
    throw Exception('Failed to load album');
  }
}

class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  late Future<Activity> futureActivity;
  bool isFirst = true;

  @override
  void initState() {
    super.initState();
    // futureActivity = fetchActivity();
    _fetchRandomActivity();
  }

  void _fetchRandomActivity() {
    setState(() {
      futureActivity = fetchActivity();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Random Activity Viewer'),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isFirst = !isFirst;
              });
            },
            icon: Icon(Icons.switch_access_shortcut),
          ),
        ],
      ),
      body: FutureBuilder(
        future: futureActivity,
        builder: (context, snapshot) {
          // if (snapshot.connectionState == ConnectionState.waiting) {
          //   widget = CircularProgressIndicator();
          // }
          if (snapshot.hasData) {
            Activity activity = snapshot.data!;
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: AnimatedCrossFade(
                firstChild: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HeroWidget(title: activity.activity),
                    Text(
                      'Activity: ${activity.activity}',
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(height: 8),
                    Text('Availability: ${activity.availability}'),
                    Text('Type: ${activity.type}'),
                    Text('Participants: ${activity.participants}'),
                    Text('Price: ${activity.price}'),
                    Text('Accessibility: ${activity.accessibility}'),
                    Text('Duration: ${activity.duration}'),
                    Text(
                      'Kid Friendly: ${activity.kidFriendly ? 'Yes' : 'No'}',
                    ),
                    SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () {
                        _fetchRandomActivity();
                      },
                      child: Text('Fetch Another Activity'),
                    ),
                  ],
                ),
                secondChild: Center(
                  child: Image.asset('assets/images/bg2.jpg'),
                ),
                crossFadeState: isFirst
                    ? CrossFadeState.showFirst
                    : CrossFadeState.showSecond,
                duration: Duration(milliseconds: 1000),
              ),
            );
          } else if (snapshot.hasError) {
            return Text('${snapshot.error}');
          }
          return const CircularProgressIndicator();
        },
      ),
    );
  }
}
