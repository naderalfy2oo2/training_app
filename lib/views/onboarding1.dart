import 'package:flutter/material.dart';
import 'package:training_app/views/onboarding2.dart';

class OnboardingView1 extends StatelessWidget {
  const OnboardingView1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/on_boarding1.png"),
            Text(
              '                                    SEARCH & PICK   \n                     \n             We have dedicated set of products and \n            routines hand picked for every skin type. ',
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
                      builder: (context) => const OnboardingView2(),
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
