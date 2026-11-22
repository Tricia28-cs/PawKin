

import 'package:flutter/material.dart';
import 'screens/main_navigation.dart';

void main() {
  runApp(const PawKinApp());
}

class PawKinApp extends StatelessWidget {
  const PawKinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PawKin',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}
