import 'dart:async';

import 'package:flutter/material.dart';
import 'package:paylix/core/helper/assets_manager.dart';
import 'package:paylix/features/Splash/screens/intro.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer.periodic(Duration(seconds: 2), (timer) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => IntroScreen()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Center(
      child: Image.asset(
        AssetsManager.logo,
        height: size.height * 1,
        width: size.width * 1,
        scale: 1,
      ),
    );
  }
}
