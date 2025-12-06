import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/start_trip_screen.dart';
import 'screens/active_trip_screen.dart';
import 'screens/emergency_contacts_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const TripSafetyApp());
}

class TripSafetyApp extends StatelessWidget {
  const TripSafetyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trip Safety',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1e3a8a), // Xanh dương đậm
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
      routes: {
        '/start_trip': (context) => const StartTripScreen(),
        '/active_trip': (context) => const ActiveTripScreen(),
        '/emergency_contacts': (context) => const EmergencyContactsScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}