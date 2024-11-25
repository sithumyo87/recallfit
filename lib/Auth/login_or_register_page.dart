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
        return Login(
          onTap: tooglePages,
        );
      } else {
        return Register(
          onTap: tooglePages,
        );
      }
    }else{
      if (showLoginPage) {
        getData();
        return Register(
          onTap: tooglePages,
        );
        
      } else {
        return Login(
          onTap: tooglePages,
        );
      }
    }
   
  }
}