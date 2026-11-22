
import 'package:flutter/material.dart';

class DailyCareScreen extends StatefulWidget {
  const DailyCareScreen({super.key});

  @override
  State<DailyCareScreen> createState() => _DailyCareScreenState();
}

class _DailyCareScreenState extends State<DailyCareScreen> {
  final Map<String, bool> activities = {
    'Feeding': false,
    'Water': false,
    'Exercise': false,
    'Grooming': false,
    'Bathroom': false,
    'Sleep': false,
  };

  final Map<String, IconData> activityIcons = {
    'Feeding': Icons.restaurant,
    'Water': Icons.water_drop,
    'Exercise': Icons.directions_walk,
    'Grooming': Icons.content_cut,
    'Bathroom': Icons.cleaning_services,
    'Sleep': Icons.bedtime,
  };

  void resetActivities() {
    setState(() {
      for (final activity in activities.keys) {
        activities[activity] = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final completed =
        activities.values.where((isDone) => isDone).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Care'),
        backgroundColor: Colors.lightBlue.shade100,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: Icon(
              Icons.calendar_month,
              size: 75,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Today\'s Pet Care',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '$completed of ${activities.length} activities completed',
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 15),
          LinearProgressIndicator(
            value: completed / activities.length,
            minHeight: 10,
            borderRadius: BorderRadius.circular(10),
          ),
          const SizedBox(height: 25),

          ...activities.keys.map(
            (activity) => Card(
              child: CheckboxListTile(
                secondary: Icon(
                  activityIcons[activity],
                  color: Colors.blue,
                ),
                title: Text(activity),
                value: activities[activity],
                onChanged: (value) {
                  setState(() {
                    activities[activity] = value ?? false;
                  });
                },
              ),
            ),
          ),

          const SizedBox(height: 25),
          ElevatedButton.icon(
            onPressed: resetActivities,
            icon: const Icon(Icons.refresh),
            label: const Text('Reset Activities'),
          ),
        ],
      ),
    );
  }
}
