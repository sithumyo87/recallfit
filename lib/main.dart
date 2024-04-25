import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:workout/Auth/Account.dart';
import 'package:workout/Auth/Login.dart';
import 'package:workout/Auth/Register.dart';
import 'package:workout/Page/Diet.dart';
import 'package:workout/Page/Diet_detail.dart';
import 'package:workout/Page/Get_started.dart';
import 'package:workout/Page/Home.dart';
import 'package:workout/Page/Profile.dart';
import 'package:workout/Page/Setting.dart';
import 'package:workout/Page/Splash_screen.dart';
import 'package:workout/Page/Workout.dart';
import 'package:workout/Page/Workout_detail.dart';
import 'package:workout/Page/Workout_play.dart';
import 'package:workout/Page/Workout_program.dart';
import 'package:workout/Settings/Account_setting.dart';
import 'package:workout/Settings/Password_change.dart';
import 'package:workout/Settings/Username_change.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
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
      '/' : (context) => SplashScreen(),
      '/getStart' :(context) => GetStarted(),
      // '/login' : (context) => Login(),
      // '/register': (context) => Register(),
      '/home' :(context) => Home(),
      '/workout_detail' : (context) => WorkoutDetail(),
      '/workout_play' : (context) => WorkoutPlay(),
      '/workout' : (context) => Workout(),
      '/program': (context) => WorkoutProgram(),
      '/diet': (context) => Diet(),
      '/diet_detail': (context) => DietDetail(),
      '/profile' : (context) =>Profile(),
      '/setting': (context) => Setting(),
      '/account_setting': (context) => AccountSetting(),
      '/username_change': (context) => UsernameChange(),
      '/password_change': (context) => PasswordChange(),
     },
     theme: ThemeData(fontFamily: "Oswald",scaffoldBackgroundColor: Colors.black,
       primaryTextTheme: Typography(platform: TargetPlatform.iOS).white,
     textTheme: Theme.of(context).textTheme.apply(fontFamily: 'Oswald')),
    );
  }
}


