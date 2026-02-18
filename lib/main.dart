import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/auth_provider.dart';
import 'ui/screens/login_screen.dart';
import 'ui/screens/signup_screen.dart';
import 'ui/screens/dashboard_screen.dart';
import 'ui/screens/notes_screen.dart';
import 'ui/screens/add_note_screen.dart';
import 'ui/screens/profile_screen.dart';
import 'utils/theme.dart';
import 'models/user_model.dart';

void main() {
  runApp(const ProviderScope(child: StudySphereApp()));
}

class StudySphereApp extends ConsumerWidget {
  const StudySphereApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return MaterialApp(
      title: 'StudySphere',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: authState.when(
        data: (User? user) {
          if (user != null) {
            return const DashboardScreen();
          } else {
            return const LoginScreen();
          }
        },
        loading: () =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
      ),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/notes': (context) => const NotesScreen(),
        '/add-note': (context) => const AddNoteScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
