
import 'package:flutter/material.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({super.key});

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  final vaccineController = TextEditingController();
  final dateController = TextEditingController();

  final List<Map<String, String>> vaccinations = [];

  @override
  void dispose() {
    vaccineController.dispose();
    dateController.dispose();
    super.dispose();
  }

  void saveVaccination() {
    if (vaccineController.text.trim().isEmpty ||
        dateController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in both fields'),
        ),
      );
      return;
    }

    setState(() {
      vaccinations.add({
        'name': vaccineController.text.trim(),
        'date': dateController.text.trim(),
      });
      vaccineController.clear();
      dateController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Vaccination added!'),
      ),
    );
  }

  Future<void> selectDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (selectedDate != null) {
      dateController.text =
          '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health & Vaccination'),
        backgroundColor: Colors.lightBlue.shade100,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.medical_services,
                size: 75,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Vaccination Records',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: vaccineController,
              decoration: const InputDecoration(
                labelText: 'Vaccine Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: dateController,
              readOnly: true,
              onTap: selectDate,
              decoration: const InputDecoration(
                labelText: 'Vaccination Date',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.calendar_month),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveVaccination,
                child: const Text('Save Vaccination'),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Saved Vaccinations',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            if (vaccinations.isEmpty)
              const Text('No vaccination records yet.'),
            ...vaccinations.map(
              (vaccine) => Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.vaccines,
                    color: Colors.green,
                  ),
                  title: Text(vaccine['name'] ?? ''),
                  subtitle: Text(
                    'Date: ${vaccine['date'] ?? ''}',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
