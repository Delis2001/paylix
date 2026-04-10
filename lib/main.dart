import 'package:flutter/material.dart';
import 'package:paylix/features/Splash/screens/splash.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(
        useMaterial3: true,
      ).copyWith(scaffoldBackgroundColor: Color(0xffF5F5F5)),
      home: Scaffold(body: SplashScreen()),
    );
  }
}
