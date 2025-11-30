import 'package:flutter/material.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';

class VerifyView extends StatefulWidget {
  const VerifyView({super.key});

  @override
  State<VerifyView> createState() => _VerifyViewState();
}

class _VerifyViewState extends State<VerifyView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Image.asset('assets/images/logo.png', height: 62, width: 67),

                SizedBox(height: 40),
                Text(
                  'Verify Code',
                  style: TextStyle(
                    color: Color(0xff434C6D),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 40),

                Center(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: ' We just sent a 4-digit verification code to',
                          style: TextStyle(color: Color(0xff434C6D)),
                        ),

                        TextSpan(
                          text: ' \n +20 1022658997.',
                          style: TextStyle(
                            color: Color(0xff434C6D),
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        TextSpan(
                          text:
                              'Enter the code in the box \n                             below to continue. ',
                          style: TextStyle(color: Color(0xff434C6D)),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 40),
                Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Edit the Number',
                      style: TextStyle(color: Colors.pinkAccent),
                    ),
                  ),
                ),

                PinCodeTextField(
                  maxLength: 4,
                  autofocus: true,
                  hideCharacter: false,
                  highlight: true,
                  hasTextBorderColor: Colors.pinkAccent,

                  pinBoxRadius: BorderSide.strokeAlignInside,

                  pinTextStyle: TextStyle(color: Colors.black, fontSize: 18),

                  //controller: TextEditingController(),
                ),

                Row(
                  children: [
                    Text('Didn’t receive a code?'),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Resend',
                        style: TextStyle(color: Colors.pinkAccent),
                      ),
                    ),
                    SizedBox(width: 144.96),

                    Text('0:36'),
                  ],
                ),

                SizedBox(height: 113),

                SizedBox(
                  height: 65,
                  width: 268,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Colors.pinkAccent,
                      ),
                    ),

                    onPressed: () {},
                    child: Text('Done', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
