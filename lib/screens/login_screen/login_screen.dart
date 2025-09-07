import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final user = TextEditingController();
  final password = TextEditingController();
  String? errorMsg;
  void login() {
    const userName = 'admin';
    const userPassword = '1234';
    if (user.text == userName && password.text == userPassword) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      setState(() {
        errorMsg = 'Invalid credentials';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Login', style: TextStyle(fontSize: 22)),
              SizedBox(height: 16),
              TextField(
                controller: user,
                decoration: InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                ),
                onTap: () {
                  SystemChannels.textInput.invokeMethod('TextInput.show');
                },
              ),
              SizedBox(height: 20),
              TextField(
                controller: password,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                onTap: () {
                  SystemChannels.textInput.invokeMethod('TextInput.show');
                },
              ),
              SizedBox(height: 20),
              FilledButton(
                  onPressed: login,
                  style: FilledButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50)),
                  child: Text('Login')),
            ],
          ),
        ),
      ),
    ));
  }
}
