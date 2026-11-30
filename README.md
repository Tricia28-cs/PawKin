# pawkin

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
## Development setup

### Requirements
- Flutter SDK (run `flutter doctor` to check)
- Access to the team Supabase project and this GitHub repo

### First-time setup
1. Clone the repo and switch to your own branch:
   ```
   git clone https://github.com/Tricia28-cs/PawKin.git
   cd PawKin
   git switch -c your-branch-name
   ```
2. Install dependencies:
   ```
   flutter pub get
   ```
3. Create your local keys file by copying the example:
   ```
   cp env.example.json env.json
   ```
4. Open `env.json` and fill in the project URL and anon (publishable) key.
   Ask the backend lead (Member B) for these values privately. Do not post them in the repo.
5. Run the app:
   ```
   flutter run -d chrome --dart-define-from-file=env.json
   ```

### Testing login, session and logout
```
flutter run -d chrome -t lib/auth_test.dart --dart-define-from-file=env.json
```
Sign in, refresh the page (the session should persist), then sign out.

### Keeping secrets out of the code
- `env.json` is listed in `.gitignore`. Never commit it.
- The app only uses the anon (publishable) key. Never use the `service_role` or secret key in the app.
- Commit changes to `env.example.json` only with placeholder values.