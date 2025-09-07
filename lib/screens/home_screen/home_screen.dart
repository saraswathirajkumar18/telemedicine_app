import 'package:flutter/material.dart';
import 'package:telemedicine_app/screens/doctor_status/doctor_status.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Welcome to Telemedicine',
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
                ),
                SizedBox(height: 16),
                FilledButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/book'),
                  style: FilledButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50)),
                  child: const Text('Book Appointment',
                      style: TextStyle(fontSize: 18)),
                ),
                SizedBox(
                  height: 20,
                ),
                FilledButton.tonal(
                  onPressed: () => Navigator.of(context)
                      .push(MaterialPageRoute(builder: (_) => DoctorStatus())),
                  style: FilledButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50)),
                  child: const Text('Doctor Status',
                      style: TextStyle(fontSize: 18)),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
