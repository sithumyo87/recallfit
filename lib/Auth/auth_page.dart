import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Auth/Login.dart';
import 'package:workout/Auth/Register.dart';
import 'package:workout/Auth/login_or_register_page.dart';
import 'package:workout/Page/Home.dart';

class AuthPage extends StatefulWidget {
  final typeSign;
  const AuthPage({super.key,required this.typeSign });

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
   String? typeSign;
  bool showLoginPage = true;

  void tooglePages(){
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }
  @override
  Widget build(BuildContext context) {
    print(widget.typeSign );
    return Scaffold(
      body: StreamBuilder<User?>(stream: FirebaseAuth.instance.authStateChanges(),builder: (context,snapshot){
        if(snapshot.hasData){
          return Home();
        }else{
         return LoginOrRegisterPage(typeSign: widget.typeSign);
        }
      },),
    );
  }
}