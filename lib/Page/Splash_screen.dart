import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:workout/Auth/auth_page.dart';
import 'package:workout/Page/Get_started.dart';
import 'package:workout/Page/Home.dart';
import 'package:workout/Page/Language.dart';
import 'package:workout/util/Loading.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final FirebaseAuth auth = FirebaseAuth.instance;
  @override
  void initState() {
    super.initState();
    getData();
  }

  void getData() async {
    bool result = await InternetConnectionChecker().hasConnection;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var email = prefs.getString('email');
    if (result == true) {
      Future.delayed(Duration(seconds: 3), () {
        if (email != null) {
           Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Home()));
        } else {
           Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => GetStarted()));
        }
       
      });
    } else {
      print('No internet :( Reason:');
      showDialog(
          context: context,
          builder: (context) => AlertDialog(
                title: Text("No Internet"),
                content: Text("Check your internet connection"),
                actions: [
                  refreshBut(),
                ],
              ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         toolbarHeight: 100,
        backgroundColor: Colors.black,
        elevation: 0,
        title: GestureDetector(
            onTap: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => Language()));
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 20,top: 20),
              child: Align(
                  alignment: Alignment.centerRight,
                  child: Image.asset('assets/image/selectlang.png',
                      height: 70, width: 70)),
            )),
      ),
      body: StreamBuilder<Object>(
          stream: null,
          builder: (context, snapshot) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 100),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/image/logo.png', height: 150, width: 150),
                    Loading(),
                  ],
                ),
              ),
            );
          }),
    );
  }

  Widget refreshBut() {
    return ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, "/");
        },
        child: Text("Try Again"));
  }
}
