import 'package:excelerate/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:excelerate/screens/admin_home_screen.dart';
import 'screens/role_selection_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: SafeArea(child: RoleSelectionScreen())),
    );
  }
}
