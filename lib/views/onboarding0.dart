import 'package:flutter/material.dart';
import 'package:training_app/views/onboarding1.dart';

class OnboardingView0 extends StatefulWidget {
  const OnboardingView0({super.key});

  @override
  State<OnboardingView0> createState() => _OnboardingView0State();
}

class _OnboardingView0State extends State<OnboardingView0> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/on_boarding0.png"),
            Text(
              '                                            WELCOME!   \n                        Makeup has the power to transform your               \n                       mood and empowers you to be a more \n                                         confident person. ',
              style: TextStyle(color: Color(0xfff434C6D)),
            ),
            SizedBox(height: 30),
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Color(0xfff434C6D),
                borderRadius: BorderRadius.circular(3),
              ),

              child: IconButton(
                color: Colors.white,

                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OnboardingView1(),
                    ),
                  );
                },
                icon: Icon(Icons.arrow_forward_ios),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
