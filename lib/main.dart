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



// this is my main.dart code i have added it below as commnets .................................................................

// import 'package:Excelerate/screens/signup_screen.dart';
// import 'package:flutter/material.dart';
// import 'screens/login_screen.dart';
// import 'screens/home.dart';
// import 'theme/app_theme.dart';
// // import 'screens/internship_list_admin_screen.dart';

// void main() {
//   runApp(const AuthUIApp());
// }

// /// Root widget for the Login/Signup UI demo.
// ///
// /// This app wires up Material 3 theming and starts on [LoginScreen].
// /// It is UI-only: no backend, network, or persistence is included.
// class AuthUIApp extends StatelessWidget {
//   const AuthUIApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Excelerate',
//       debugShowCheckedModeBanner: false,
//       theme: AppTheme.lightTheme,
//       home: const LoginScreen(),
//       // home: const HomeScreen(),
//       // home: const InternshipListAdminScreen(),
//       // home: const SignupScreen(),
//     );
//   }
// }

