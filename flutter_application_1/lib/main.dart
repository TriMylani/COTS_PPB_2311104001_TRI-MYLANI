import 'package:flutter/material.dart';
import 'presentation/pages/dashboard/dashboard_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Besar',
      home: const DashboardPage(), // 👈 INI KUNCI
    );
  }
}
