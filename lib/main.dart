import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:excelerate/services/auth_service.dart';
import 'firebase_options.dart';
import 'screens/role_selection_screen.dart';
import 'screens/learner/main_navigation.dart';
import 'screens/admin/admin_home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Excelerate',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF7941D),
        ),
        useMaterial3: true,
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {

        // Still loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: Color(0xFFF7941D),
              ),
            ),
          );
        }

        // Not logged in — go to role selection
        if (!snapshot.hasData || snapshot.data == null) {
          return const RoleSelectionScreen();
        }

        // Logged in — check role and route accordingly
        return FutureBuilder<String?>(
          future: AuthService().getUserRole(),
          builder: (context, roleSnapshot) {

            // Still checking role
            if (roleSnapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFFF7941D),
                  ),
                ),
              );
            }

            final role = roleSnapshot.data;

            if (role == 'admin') {
              return const AdminHomeScreen();
            } else if (role == 'learner') {
              return const MainNavigation();
            } else {
              // Unknown role — sign out and go to role selection
              AuthService().signOut();
              return const RoleSelectionScreen();
            }
          },
        );
      },
    );
  }
}