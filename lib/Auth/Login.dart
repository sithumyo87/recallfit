import 'dart:convert';
import 'dart:ffi';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:workout/Auth/model.dart';
import 'package:workout/Auth/Forget_password.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Home.dart';
import 'package:workout/net/firebase.dart';
import 'package:workout/api/apilink.dart';
import 'package:workout/util/Loading.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';


class Login extends StatefulWidget {
   final Function()? onTap;
  const Login({super.key,required this.onTap});

  @override
  State<Login> createState() => _LoginState();

  
}



class _LoginState extends State<Login> {
 
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
    final GoogleSignIn googleSignIn = GoogleSignIn();

  ValueNotifier userCredential = ValueNotifier('');
   final FirebaseAuth _auth = FirebaseAuth.instance;
  
  final textFieldFocusNode = FocusNode();
  bool _obscured = true;

  void signInUserWithBackend() async{
    String email = emailController.text;
    String password = passwordController.text;
    print(password);
    print(apiPath);
     try{
    var response = await http.post(
        // ignore: unnecessary_brace_in_string_interps
        Uri.parse(
          '${apiPath}/login'),
        body: {
          'email' : email,
          'password' : password,
        }
      );
      if(response.statusCode == 200){
        
        var data = jsonDecode(response.body);
        print(data);
        print('Login successfully');
        var isPremium = int.parse(data["user"]["is_premium"]);
        // var height = int.parse(data["user"]["height"] ?? 0) ?? 0;
       var height = data["user"]["height"].runtimeType == Null ? 0 : int.parse(data["user"]["height"]);
       var gender = data["user"]["gender"].runtimeType == Null ? 0 : int.parse(data["user"]["gender"]);
       var weight = data["user"]["weight"].runtimeType == Null ? 0 : int.parse(data["user"]["weight"]);
        // var gender = int.parse(data["user"]["gender"] ?? 0) ?? 0;
        // var weight = int.parse(data["user"]["weight"] ?? 0) ?? 0;
        
      
        // print(data["user"]["is_premium"].runtimeType);
         SharedPreferences prefs = await SharedPreferences.getInstance();
         await prefs.setString("name", data["user"]["name"]);
        await prefs.setInt("id", data["user"]["id"]);
         await prefs.setString("email", data["user"]["email"]);
         await prefs.setString("age", data["user"]["age"] ?? "");
         await prefs.setInt("height", height );
         await prefs.setInt("gender",gender );
        await prefs.setInt("weight", weight );
        await prefs.setInt("is_premium", isPremium);
  //  Navigator.push(
            // context, MaterialPageRoute(builpushReepder: (context) => Home()));
            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => Home()));
      }else {
        // Navigator.pop(context);
        showAlertDialog('wrong credentials!', context);
        print('failed');
      }
    }catch(e){
      Navigator.pop(context);
      print(e.toString());
      print("failed at catch");
    }


  }
  void singUserIn() async{
    showDialog(context: context, builder: (context){
      return const Center(
        child: CircularProgressIndicator(),
      );
    
    });
    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: emailController.text, password: passwordController.text);
      Navigator.of(context, rootNavigator: true).pop();
    } on FirebaseAuthException catch(e){
      Navigator.pop(context);
      if (e.code == 'user-not-found') {
    print('No user found for that email.');
  } else if (e.code == 'wrong-password') {
    print('Wrong password provided for that user.');

       showAlertDialog('wrong credentials', context);
      }else{
        showAlertDialog('No User Found', context);
      }
    }

    
  }

  Future<Resource?> signInWithFacebook() async {
    try {
      final LoginResult loginResult = await FacebookAuth.instance.login();
      switch (loginResult.status) {
        case LoginStatus.success:
          final AuthCredential facebookCrediential =
              FacebookAuthProvider.credential(loginResult.accessToken!.token);
          final UserCredential =
              await _auth.signInWithCredential(facebookCrediential);
          return Resource(status: Status.Success);
        case LoginStatus.cancelled:
          return Resource(status: Status.Cancelled);
        case LoginStatus.failed:
          return Resource(status: Status.Error);
        default:
          return null;
      }
      // if (loginResult.status == LoginStatus.success) {
      //   final AccessToken accessToken = loginResult.accessToken!;
      //   final OAuthCredential credential =
      //       FacebookAuthProvider.credential(accessToken.token);
      //       Navigator.push(
      //       context, MaterialPageRoute(builder: (context) => Home()));
      //   return await FirebaseAuth.instance.signInWithCredential(credential);

      // } else {
      //   throw FirebaseAuthException(
      //     code: 'Facebook Login Failed',
      //     message: 'The Facebook login was not successful.',
      //   );
      // }
    } on FirebaseAuthException catch (e) {
      // Handle Firebase authentication exceptions
      print('Firebase Auth Exception: ${e.message}');
      throw e; // rethrow the exception
    } catch (e) {
      // Handle other exceptions
      print('Other Exception: $e');
      throw e; // rethrow the exception
    }
  }

  Future<void> _signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleSignInAccount =
          await googleSignIn.signIn();
          showDialog(
        context: context,
        builder: (BuildContext context) => Loading(),
      ); 
      if (googleSignInAccount != null) {
        final GoogleSignInAuthentication googleSignInAuthentication =
            await googleSignInAccount.authentication;
        final AuthCredential credential = GoogleAuthProvider.credential(
            accessToken: googleSignInAuthentication.accessToken,
            idToken: googleSignInAuthentication.idToken);
        await _auth.signInWithCredential(credential);
        userSetup("free","","");
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => Home()));
      }
    } catch (e) {
      print('Other Exception: $e');
      throw e; 
    }
  }

  Future<void> loginWithEmailAndPassword(String email, String password) async {
    try {
      final authResult = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      if (authResult.user != null) {
        Navigator.of(context).pushReplacementNamed('home');
      }
    } on FirebaseAuthException catch (e) {
      print(e.toString());
      if (e.code == 'wrong-password') {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Wrong Password"),
        ));
      } else if (e.code == 'user-not-found') {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("User not found"),
        ));
      } else if (e.code == 'invalid-email') {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Invalid E-Mail"),
        ));
      }
      return null;
    }
  }
  

  void _toggleObscured() {
    setState(() {
      _obscured = !_obscured;
      if (textFieldFocusNode.hasPrimaryFocus)
        return; // If focus is on text field, dont unfocus
      textFieldFocusNode.canRequestFocus =
          false; // Prevents focus if tap on eye
    });
  }
  @override
  
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.black,
      body:  SingleChildScrollView(
        child: Padding(
          padding:const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(top: 140.0),
                child: Center(
                  child: Container(
                      width: 200,
                      height: 100,
                      /*decoration: BoxDecoration( 
                    color: Colors.red, 
                    borderRadius: BorderRadius.circular(50.0)),*/
                      child: Image.asset('assets/image/logo.png')),
                ),
              ),
              Text('Sign in To Continue',style:  TextStyle(color: Constant.primary),),
              SizedBox(height: 19,),
              Padding(
                //padding: const EdgeInsets.only(left:15.0,right: 15.0,top:0,bottom: 0),
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  controller: emailController,
                  decoration: InputDecoration(
                       prefixIcon: Icon(Icons.email,
                        color: Constant.primary,
                      ),
                      border: OutlineInputBorder(),
                      enabledBorder: const OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: Constant.primary, width: 0.0),
                      ),
                      labelText: 'Phone number, email or username',
                      labelStyle: TextStyle(color: Constant.primary),
                      
                      hintText: 'Enter valid email id as abc@gmail.com'),
                ),
              ),
              
              Padding(
                padding: const EdgeInsets.only(
                    left: 15.0, right: 15.0, top: 15, bottom: 0),
                //padding: EdgeInsets.symmetric(horizontal: 15),
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  controller: passwordController,
                 keyboardType: TextInputType.visiblePassword,
                  obscureText: _obscured,
                  focusNode: textFieldFocusNode,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock,
                        color: Constant.primary,
                      ),
                       suffixIcon: Padding(
                        padding: const EdgeInsets.fromLTRB(0, 0, 4, 0),
                        child: GestureDetector(
                          onTap: _toggleObscured,
                          child: Icon(
                            _obscured
                                ? Icons.visibility_rounded
                                : Icons.visibility_off_rounded,
                            size: 24,color: Constant.primary,
                          ),
                        ),
                      ),
                      border: OutlineInputBorder(),
                      enabledBorder: const OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: Constant.primary, width: 0.0),
                      ),
                      labelText: 'Password',
                      labelStyle: TextStyle(color: Constant.primary),
                      hintText: 'Enter secure password'),
                ),
              ),
               Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                child: InkWell(
                  onTap: () {
                       Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ForgetPassword()));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('Forget Password',
                          style: TextStyle(color: Constant.primary)),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 60,
                width: mSize.width /3,
                child: Container(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: ElevatedButton(
                      child: Text(
                        'Log in ',
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                      onPressed: () {
              
                        signInUserWithBackend();
                        print('Successfully log in ');
                        // Navigator.pushNamed(context, '/home');
                      },
                    ),
                  ),
                ),
              ),
              // Padding(
              //     padding:
              //         const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              //     child: InkWell(
              //       child: Row(
              //         mainAxisAlignment: MainAxisAlignment.center,
              //         children: [
              //           Text('--------- Or Sign In With ---------',
              //               style: TextStyle(color: Constant.primary)),
              //         ],
              //       ),
              //     ),
              //   ),
              //   SizedBox(
              //     height: 20,
              //   ),
              //   Padding(
              //     padding:
              //         const EdgeInsets.symmetric(vertical: 10, horizontal: 60),
              //     child: Row(
              //       mainAxisAlignment: MainAxisAlignment.center,
              //       children: [
              //         // ElevatedButton(
              //         //   style: ElevatedButton.styleFrom(
              //         //     primary: Colors.white,
              //         //     onPrimary: Colors.black,
              //         //   ),
              //         //   onPressed: () {
              //         //     // googleLogin();
              //         //     signInWithFacebook();
              //         //   },
              //         //   child: Padding(
              //         //     padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
              //         //     child: Row(
              //         //       mainAxisSize: MainAxisSize.min,
              //         //       mainAxisAlignment: MainAxisAlignment.center,
              //         //       children: const [
              //         //         Image(
              //         //           image: AssetImage(
              //         //               "assets/image/facebook_logo.png"),
              //         //           height: 18.0,
              //         //           width: 24,
              //         //         ),
              //         //       ],
              //         //     ),
              //         //   ),
              //         // ),
              //         ElevatedButton(
              //           style: ElevatedButton.styleFrom(
              //             primary: Colors.white,
              //             onPrimary: Colors.black,
              //           ),
              //           onPressed: () async{
              //             _signInWithGoogle();
              //             print("Google");
              //             // loginWithEmailAndPassword(
              //             //         emailController.text,passwordController.text);
              //             //   if (userCredential.value != null){}
              //                 // print(userCredential.value.user!.email);
              //           },
              //           child: Padding(
              //             padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
              //             child: Row(
              //               mainAxisSize: MainAxisSize.min,
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               children: const [
              //                 Image(
              //                   image:
              //                       AssetImage("assets/image/google_logo.png"),
              //                   height: 18.0,
              //                   width: 24,
              //                 ),
              //               ],
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              SizedBox(
                height: 50,
              ),
              
              Container(
                  child: Center(
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 62),
                      child: Text("Don't have account?",style: TextStyle(color: Colors.white),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 1.0),
                      child: GestureDetector(
                          onTap: widget.onTap,
                          child: Text(
                            'Create a new Account',
                            style: TextStyle(fontSize: 14, color: Colors.blue),
                          )),
                    )
                  ],
                ),
              ))
            ],
          ),
        ),
      ));
          }
       

  void showAlertDialog(String title, BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(title),
            // content: Text(content),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: title != 'Unauthorized' ? Text('CLOSE') : Text('OKAY'),
              )
            ],
          );
        });
  }
}
