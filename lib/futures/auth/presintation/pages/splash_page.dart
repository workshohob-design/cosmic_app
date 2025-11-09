import 'package:cosmic_app/core/assets/app_image.dart';
import 'package:cosmic_app/core/routes/app_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Future.delayed(Duration(seconds: 2), () async { });
      final user = FirebaseAuth.instance.currentUser;
        if (user != null ) {
          Navigator.pushNamed(context, AppPages.bottomNavBar);
        } else {
          Navigator.pushReplacementNamed(context, AppPages.signIn);
        }
    });
  }
// 99 903 96 34 , 20 008 49 59
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImage.background1),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(child: Image.asset(AppImage.splash)),
      ),
    );
  }
}
