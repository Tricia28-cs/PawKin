

import 'package:flutter/material.dart';
import 'pet_profile_screen.dart';
import 'health_screen.dart';
import 'daily_care_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PawKin'),
        backgroundColor: Colors.lightBlue.shade100,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Hello, Pet Parent! 🐾',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Welcome to your pet care dashboard.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 30),

          // My Pets
          Card(
            child: ListTile(
              leading: const Icon(Icons.pets, color: Colors.blue),
              title: const Text('My Pets'),
              subtitle: const Text('Manage your pet profiles'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PetProfileScreen(),
                  ),
                );
              },
            ),
          ),

          // Health & Vaccination
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.medical_services,
                color: Colors.red,
              ),
              title: const Text('Health & Vaccination'),
              subtitle: const Text('Track your pet health'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HealthScreen(),
                  ),
                );
              },
            ),
          ),

          // Daily Care
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.calendar_month,
                color: Colors.green,
              ),
              title: const Text('Daily Care'),
              subtitle: const Text('Manage daily activities'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DailyCareScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
