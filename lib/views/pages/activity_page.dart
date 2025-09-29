import 'package:flutter/material.dart';
import 'package:flutter_project1/data/classes/activity_class.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<BoredActivity> fetchActivity() async {
  final response = await http.get(
    Uri.parse('https://bored-api.appbrewery.com/random'),
  );

  if (response.statusCode == 200) {
    // If the server returns a 200 OK response, parse the JSON.
    return BoredActivity.fromJson(jsonDecode(response.body));
  } else {
    // If the server did not return a 200 OK response, throw an exception.
    throw Exception('Failed to load activity. Status: ${response.statusCode}');
  }
}

// -----------------------------------------------------------------------------

// --- 3. Flutter Page Widget ---
class ActivityPage extends StatefulWidget {
  const ActivityPage({super.key});

  @override
  State<ActivityPage> createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  // A Future that will hold the result of the API call
  late Future<BoredActivity> futureActivity;

  @override
  void initState() {
    super.initState();
    // Start fetching the activity when the widget is created
    futureActivity = fetchActivity();
  }

  // Helper method to refresh the activity
  void _refreshActivity() {
    setState(() {
      futureActivity = fetchActivity();
    });
  }

  // Helper widget to display a single detail row
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label:',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bored? Get an Activity! 💡'),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshActivity,
            tooltip: 'Get a new activity',
          ),
        ],
      ),
      body: Center(
        // FutureBuilder handles the state (loading, data, error) of the Future
        child: FutureBuilder<BoredActivity>(
          future: futureActivity,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              // Show a loading spinner while fetching
              return const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.teal),
                  SizedBox(height: 16),
                  Text('Finding a random activity...'),
                ],
              );
            } else if (snapshot.hasError) {
              // Show error message
              return Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 60,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Error: ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _refreshActivity,
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              );
            } else if (snapshot.hasData) {
              // Display the data once successfully loaded
              final activity = snapshot.data!;
              return SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        // Main Activity
                        const Text(
                          'Your Next Activity:',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.teal,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          activity.activity,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Divider(height: 30, thickness: 2),

                        // Details
                        _buildDetailRow('Type', activity.type),
                        _buildDetailRow(
                          'Participants',
                          '${activity.participants}',
                        ),
                        _buildDetailRow(
                          'Accessibility',
                          activity.accessibility,
                        ),
                        _buildDetailRow('Duration', activity.duration),
                        _buildDetailRow(
                          'Kid Friendly',
                          activity.kidFriendly ? 'Yes ✅' : 'No ❌',
                        ),

                        // Price and Availability Formatting
                        _buildDetailRow(
                          'Price',
                          activity.price == 0.0
                              ? 'Free 🥳'
                              : '\$${activity.price.toStringAsFixed(2)}',
                        ),
                        _buildDetailRow(
                          'Availability',
                          '${(activity.availability * 100).toInt()}%',
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
            // Should not happen, but return an empty container as a fallback
            return const SizedBox.shrink();
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _refreshActivity,
        backgroundColor: Colors.teal,
        tooltip: 'New Activity',
        child: const Icon(Icons.casino),
      ),
    );
  }
}
