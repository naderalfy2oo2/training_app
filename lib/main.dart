import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:training_app/views/login.dart';
import 'package:training_app/views/onboarding0.dart';
import 'package:training_app/views/onboarding1.dart';
import 'package:training_app/views/onboarding2.dart';

ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final isDark = prefs.getBool("isDark") ?? false;

  themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeNotifier,
      builder: (context, ThemeMode currentMode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          theme: ThemeData(
            primarySwatch: Colors.deepPurple,
            brightness: Brightness.light,
          ),

          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primarySwatch: Colors.deepPurple,
          ),

          themeMode: currentMode,

          initialRoute: '/',

          routes: {
            '/': (context) => OnboardingView0(),
            '/onboarding0': (context) => OnboardingView0(),
            '/onboarding1': (context) => OnboardingView1(),
            '/onboarding2': (context) => OnboardingView2(),
            '/login': (context) => LoginView(),
          },
        );
      },
    );
  }
}
