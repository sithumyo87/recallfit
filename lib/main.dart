import 'package:flutter/material.dart';
import 'package:workout/Auth/Account.dart';
import 'package:workout/Page/Home.dart';
import 'package:workout/Page/Workout.dart';
import 'package:workout/Page/Workout_detail.dart';
import 'package:workout/Page/Workout_play.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
      
      debugShowCheckedModeBanner: false,
     routes: {
      '/' : (context) => Home(),
      '/workout_detail' : (context) => WorkoutDetail(),
      '/workout_play' : (context) => WorkoutPlay(),
      '/workout' : (context) => Workout(),
     },
     theme: ThemeData(fontFamily: "English",scaffoldBackgroundColor: Colors.black,
       primaryTextTheme: Typography(platform: TargetPlatform.iOS).white,
    textTheme: Typography(platform: TargetPlatform.iOS).white),
    );
  }
}


