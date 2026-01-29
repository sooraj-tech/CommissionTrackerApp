import 'package:flutter/material.dart';
import 'DashboardScreen.dart'; // your home screen

class CommissionTrackerApp extends StatelessWidget {
  const CommissionTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Commission Tracker',
      debugShowCheckedModeBanner: false, // <-- remove debug banner
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const DashboardScreen(),
    );
  }
}
