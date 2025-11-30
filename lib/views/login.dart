import 'package:flutter/material.dart';
import 'package:training_app/main.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  List<String> Phone = ['+02', '+099', '+0123'];
  String? currentPhone = '+02';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          actions: [
            Switch(
              value: themeNotifier.value == ThemeMode.dark,
              onChanged: (value) {
                themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,

              children: [
                Image.asset('assets/images/login.png'),
                SizedBox(height: 25),
                Text(
                  '                  Login Now',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xffff434C6D),
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  '           Please enter the details below to continue',
                  style: TextStyle(color: Color(0xff8E8EA9)),
                ),
                SizedBox(height: 25),

                // IntlPhoneField(
                //   decoration: InputDecoration(
                //     labelText: 'Phone Number',
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.circular(20),
                //       borderSide: BorderSide(width: 285),
                //     ),
                //   ),
                // ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 22),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: DropdownButton<String>(
                          value: currentPhone,
                          items: Phone.map((item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child: Text(item),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              currentPhone = value;
                            });
                          },
                        ),
                      ),
                    ),

                    SizedBox(width: 12),

                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: 'Phone Number',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),

                    hintText: 'your password',
                    suffixIcon: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.remove_red_eye_sharp),
                    ),
                  ),
                ),

                Align(
                  alignment: AlignmentGeometry.bottomRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'forget password',
                      style: TextStyle(color: Colors.pinkAccent),
                    ),
                  ),
                ),

                SizedBox(
                  width: 250,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Colors.pinkAccent,
                      ),
                    ),
                    onPressed: () {},
                    child: Text('Login', style: TextStyle(color: Colors.white)),
                  ),
                ),

                Align(
                  alignment: AlignmentGeometry.bottomCenter,

                  child: Row(
                    //crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('            Don’t have an account?'),

                      //SizedBox(width: 3),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'forget password',
                          style: TextStyle(color: Colors.pinkAccent),
                        ),
                      ),
                    ],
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
