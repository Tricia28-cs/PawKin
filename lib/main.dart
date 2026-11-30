import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/main_navigation.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: const String.fromEnvironment('SUPABASE_URL'),
    anonKey: const String.fromEnvironment('SUPABASE_ANON_KEY'),
  );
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
        useMaterial3: true,
        fontFamily: 'HankenGrotesk',
        scaffoldBackgroundColor: const Color(0xFFFFFAF1),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4964A2),
        ),
      ),
      home: const MainNavigation(),
    );
  }
}
