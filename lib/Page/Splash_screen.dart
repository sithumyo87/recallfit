import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Auth/auth_page.dart';
import 'package:workout/Page/Get_started.dart';
import 'package:workout/Page/Home.dart';
import 'package:workout/util/Loading.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      if (FirebaseAuth.instance.currentUser != null) {
       Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>Home()));
      } else {
       Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>GetStarted()));
      }
      
    });
    return Scaffold(
      body: StreamBuilder<Object>(
          stream: null,
          builder: (context, snapshot) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/image/logo.png', height: 150, width: 150),
                  Loading(),
                ],
              ),
            );
          }),
    );
  }
}
