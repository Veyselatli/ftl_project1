import 'package:flutter/material.dart';
import 'app/app_shell.dart';

void main() => runApp(const ScheduleMockApp());

class ScheduleMockApp extends StatelessWidget {
  const ScheduleMockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Schedule Mock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false, fontFamily: 'Roboto'),
      home: const AppShell(), // ✅ merkezi kabuk
    );
  }
}