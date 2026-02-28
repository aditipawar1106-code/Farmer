import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> userData = {
      "role": "Supplier", // or "Farmer"
      "fname": "Aditi",
      "lname": "Pawar",
      "gender": "Female",
      "dob": DateTime(2003, 7, 15),
      "mobile": "9876543210",
      "address": "Nagpur, Maharashtra",
      "pincode": "440001",
    };

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dashboard',
      theme: ThemeData(primarySwatch: Colors.green),
      home: DashboardScreen(userData: userData),
    );
  }
}