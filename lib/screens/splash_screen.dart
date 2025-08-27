import 'package:flutter/material.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 164, 193, 218),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
 Image.asset(
              "assets/vecteezy_abstract-geometric-logo-or-infinity-line-logo-for-your-company_8214517-removebg-preview.png", 
              height: 500,
              width: 250,
            ),            const SizedBox(height: 20),
            // const Text("ATTENDANCE MANAGER",
            //     style: TextStyle(
            //         color: Colors.white,
            //         fontSize: 22,
            //         fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
