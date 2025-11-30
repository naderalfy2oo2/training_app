import 'package:flutter/material.dart';
import 'package:training_app/views/login.dart';

class OnboardingView2 extends StatefulWidget {
  const OnboardingView2({super.key});

  @override
  State<OnboardingView2> createState() => _OnboardingView2State();
}

class _OnboardingView2State extends State<OnboardingView2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/on_boarding2.png",
              height: 253,
              width: 253,
            ),
            SizedBox(height: 46),
            Center(
              child: Text(
                '         PUCH NOTIFICATIONS',
                style: TextStyle(color: Color(0xfff434C6D)),
              ),
            ),
            Text(
              'Allow notifications for new makeup & \n                  cosmetics offers.',
              style: TextStyle(color: Color(0xfff434C6D)),
            ),

            SizedBox(height: 30),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Color(0xff434C6D)),
              ),

              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginView()),
                );
              },
              child: Text(
                'let’s start!',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
