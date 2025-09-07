import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
//code start execution from initstate()
//after calling parent method
//timer is started using future.delalyed
// so it call stmt in build()
// Call splash screen
// Future.delayed completes (after 2 sec)
// check initstate()->if (!mounted) return;
// If widget is still in the tree, call navigator nav to new page.
// Navigation happens
// SplashScreen widget is removed and LoginPage widget is pushed in place.
// build() of LoginPage runs → the login screen appears.

  @override
  void initState() {
//super.initstate():
//-used to include parentclass porpeties like setup widget lifecycle
//-mark the widget state using mount.
    super.initState();
//delay the initstate() process
//Every State object has a property called mounted.
//mount==true->widget is still in the widget tree.
//mount==false->widget is disposed (removed from tree).
    // Wait until the first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, '/login');
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 48, 48, 204),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.local_hospital,
                  color: Colors.white,
                  size: 40,
                ),
                Text('TeleMedicine',
                    style: TextStyle(color: Colors.white, fontSize: 40)),
                SizedBox(width: 5),
                Icon(Icons.medical_services, color: Colors.white, size: 40),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
