import 'package:flutter/material.dart';
import 'package:sems_/screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/devices_screen.dart';

void main() {
  runApp(const SEMSApp());
}

class SEMSApp extends StatelessWidget {
  const SEMSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SEMS',
      theme: ThemeData(primarySwatch: Colors.green, fontFamily: 'Cairo'),
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/devices': (_) => const DevicesScreen(token: ''),
        '/home': (_) => const HomeScreen(username: '', token: ''),
      },
    );
  }
}
