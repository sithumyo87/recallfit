import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Auth/Login.dart';
import 'package:workout/Auth/Register.dart';
import 'package:workout/net/firebase.dart';

class LoginOrRegisterPage extends StatefulWidget {
  final typeSign;
  const LoginOrRegisterPage({super.key, required this.typeSign});

  @override
  State<LoginOrRegisterPage> createState() => _LoginOrRegisterPageState();
}

class _LoginOrRegisterPageState extends State<LoginOrRegisterPage> {
  String? typeSign;
   bool showLoginPage = true;

  void tooglePages() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }
  @override
  Widget build(BuildContext context) {
    print(widget.typeSign);
    if(widget.typeSign == "login"){
      print("This is login");
      if (showLoginPage) {
        print("h3");

        return Login(
          onTap: tooglePages,
        );
      } else {
        print("h4");

        return Register(
          onTap: tooglePages,
        );
      }
    }else{
      if (showLoginPage) {
        // getData();
        print("h1");
        return Register(
          onTap: tooglePages,
        );
        
      } else {
        print("h2");

        return Login(
          onTap: tooglePages,
        );
      }
    }
   
  }
}