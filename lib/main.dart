import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:telemedicine_app/screens/book_appointment/book_appointment.dart';
import 'package:telemedicine_app/screens/home_screen/home_screen.dart';
import 'package:telemedicine_app/screens/login_screen/login_screen.dart';
import 'package:telemedicine_app/screens/splash_screen/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/login': (_) => LoginScreen(),
        '/home': (_) => HomeScreen(),
        '/book': (_) => BookAppointment(),
      },
      title: 'Tele Medicine App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme:
            ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 48, 48, 204)),
        useMaterial3: true,
      ),
      home: SplashScreen(),
    );
  }
}
