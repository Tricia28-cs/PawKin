import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: const String.fromEnvironment('SUPABASE_URL'),
    anonKey: const String.fromEnvironment('SUPABASE_ANON_KEY'),
  );
  runApp(const AuthTestApp());
}

class AuthTestApp extends StatelessWidget {
  const AuthTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: AuthTestPage());
  }
}

class AuthTestPage extends StatefulWidget {
  const AuthTestPage({super.key});

  @override
  State<AuthTestPage> createState() => _AuthTestPageState();
}

class _AuthTestPageState extends State<AuthTestPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _auth = Supabase.instance.client.auth;
  String _message = '';

  @override
  void initState() {
    super.initState();
    _auth.onAuthStateChange.listen((_) {
      if (mounted) setState(() {});
    });
  }

  Future<void> _signIn() async {
    try {
      await _auth.signInWithPassword(
        email: _email.text.trim(),
        password: _password.text,
      );
      setState(() => _message = 'Signed in');
    } on AuthException catch (e) {
      setState(() => _message = 'Error: ${e.message}');
    }
  }

  Future<void> _signOut() async {
    await _auth.signOut();
    setState(() => _message = 'Signed out');
  }

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Auth test')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                        Text('URL: ${const String.fromEnvironment('SUPABASE_URL')}'),
            Text(user == null
                ? 'Not signed in'
                : 'Signed in as ${user.email}'),
            const SizedBox(height: 16),
            if (user == null) ...[
              TextField(
                controller: _email,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              TextField(
                controller: _password,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _signIn, child: const Text('Sign in')),
            ] else
              ElevatedButton(onPressed: _signOut, child: const Text('Sign out')),
            const SizedBox(height: 16),
            Text(_message),
          ],
        ),
      ),
    );
  }
}