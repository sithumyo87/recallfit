import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';
import 'package:workout/Auth/Account.dart';
import 'package:workout/Auth/Login.dart';
import 'package:workout/Auth/Register.dart';
import 'package:workout/Page/DietForCutting.dart';
import 'package:workout/Page/Diet_detail.dart';
import 'package:workout/Page/Get_started.dart';
import 'package:workout/Page/Home.dart';
import 'package:workout/Page/Language.dart';
import 'package:workout/Page/Profile.dart';
import 'package:workout/Page/Setting.dart';
import 'package:workout/Page/Splash_screen.dart';
import 'package:workout/Page/Workout.dart';
import 'package:workout/Page/Workout_detail.dart';
import 'package:workout/Page/Workout_play.dart';
import 'package:workout/Page/Workout_program.dart';
import 'package:workout/Page/Personal_Reg.dart';
import 'package:workout/Settings/Account_setting.dart';
import 'package:workout/Settings/Contact.dart';
import 'package:workout/Settings/Password_change.dart';
import 'package:workout/Settings/Username_change.dart';
import 'package:workout/Settings/Body_change.dart';
import 'package:workout/dependency_injection.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:workout/provider/LocaleProvider.dart';
import 'firebase_options.dart';

void main() async {
  // bool result = await InternetConnectionChecker().hasConnection;
  // if (result == true) {
    print('YAY! Free cute dog pics!');
     WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // } else {
  //   print('No internet :( Reason:');
  //     Container(width: 300,height: 200,child: Text("Pls Connect Internet",style: TextStyle(color: Colors.white),),);
  //   print(InternetConnectionCYhecker());
  // }
 
   runApp(MultiProvider(
      providers:[
        ChangeNotifierProvider(create: (_) => LocaleProvider())
      ],child: MyApp()));
  //  DependencyInjection.init();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    Locale myLocale = window.locale;
   return MaterialApp(
      
      debugShowCheckedModeBanner: false,
     routes: {
      '/' : (context) => SplashScreen(),
      '/language' : (context) => Language(),
      '/getStart' :(context) => GetStarted(),
      // '/login' : (context) => Login(),
      // '/register': (context) => Register(),
      '/home' :(context) => Home(),
      // '/workout_detail' : (context) => WorkoutDetail(1),
      // '/workout_play' : (context) => WorkoutPlay(),
      '/workout' : (context) => Workout(),
      '/program': (context) => WorkoutProgram(),
      '/dietForCutting': (context) => DietForCutting(),
      // '/diet_detail': (context) => DietDetail(),
      '/profile' : (context) =>Profile(),
      '/setting': (context) => Setting(),
      '/account_setting': (context) => AccountSetting(),
      '/username_change': (context) => UsernameChange(),
        '/body_change': (context) => BodyChange(),
      '/password_change': (context) => PasswordChange(),
      '/contact': (context) => Contact(),
     },
     theme: ThemeData(fontFamily: myLocale.languageCode == "en" ?  "Oswald" : "Padauk",scaffoldBackgroundColor: Colors.black,
       primaryTextTheme: Typography(platform: TargetPlatform.iOS).white,
     textTheme: Theme.of(context).textTheme.apply(fontFamily: 'Oswald')),
     locale: context.watch<LocaleProvider>().locale,
     localizationsDelegates: [
         AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('en', ''), // English, no country code
        Locale('my', ''), // Myanamr, no country code
      ],
    );
  }
}


