import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:workout/Auth/model.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Home.dart';
import 'package:workout/Page/Personal_Reg.dart';
import 'package:workout/net/firebase.dart';
import 'package:workout/api/apilink.dart';
import 'package:workout/util/Loading.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Register extends StatefulWidget {
   final Function()? onTap;
  const Register({super.key,required this.onTap});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final textFieldFocusNode = FocusNode();
   final passwordController = TextEditingController();
  final usernameController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final emailController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn googleSignIn = GoogleSignIn();
  // final facebookLogin = FacebookLogin();

   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  void signInUserWithBackend() async {
    try {
       if(passwordController.text ==  confirmPasswordController.text){
      var response = await http.post(
          // ignore: unnecessary_brace_in_string_interps
          Uri.parse('${apiPath}/register'),
          body: {
            'email': emailController.text,
            'password': passwordController.text,
            "name": usernameController.text,
          });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        print(data['token']);
        print('Login successfully');
         print(data);
          print('Login successfully');

          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString("name", data["user"]["name"]);
          await prefs.setInt("id", data["user"]["id"]);
          await prefs.setString("email", data["user"]["email"]);
          // await prefs.setInt("is_premium", data["user"]["is_premium"]);
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => PersonalReg()));
      } else {
        // Navigator.pop(context);
        showAlertDialog('wrong credentials!', context);
        print('failed');
      }
       }else{
         print("Hello");
        showAlertDialog("Password Dont match", context);
       }
    } catch (e) {
      Navigator.pop(context);
      print(e.toString());
    }
  }
  void signUserUp() async{
    // showDialog(context: context, builder: (context){
    //   return const Center(
    //     child: CircularProgressIndicator(),
    //   );
    // });

    try {
      if(passwordController.text ==  confirmPasswordController.text){
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: emailController.text, password: passwordController.text);
            User? updateUser = FirebaseAuth.instance.currentUser;
            updateUser!.updateDisplayName( usernameController.text,);
            userSetup("free",usernameController.text,"");
      }else{
        // Navigator.pop(context);
        print("Hello");
        showAlertDialog("Password Dont match",context);
        // Navigator.pop(context);
      }

    } on FirebaseAuthException catch (e) {
      Navigator.pop(context);
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.'); 
      }
      showAlertDialog('${e.message}', context);
    }
  }

 Future<Resource?> signInWithFacebook() async {
    try {
      final LoginResult loginResult = await FacebookAuth.instance.login();
      switch(loginResult.status){
        case LoginStatus.success:
          final AuthCredential facebookCrediential = FacebookAuthProvider.credential(loginResult.accessToken!.token);
          final UserCredential = await _auth.signInWithCredential(facebookCrediential);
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
      if (googleSignInAccount != null) {
        final GoogleSignInAuthentication googleSignInAuthentication =
            await googleSignInAccount.authentication;
        final AuthCredential credential = GoogleAuthProvider.credential(
            accessToken: googleSignInAuthentication.accessToken,
            idToken: googleSignInAuthentication.idToken);
        await _auth.signInWithCredential(credential);
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => Home()));
      }
    } catch (e) {
      print(e);
    }
  }
  bool _obscured1 = true;
  bool _obscured2 = true;

  void _toggleObscured1() {
    setState(() {
      _obscured1 = !_obscured1;
      if (textFieldFocusNode.hasPrimaryFocus)
        return; // If focus is on text field, dont unfocus
      textFieldFocusNode.canRequestFocus =
          false; // Prevents focus if tap on eye
    });
  }

   void _toggleObscured2() {
    setState(() {
      _obscured2 = !_obscured2;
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
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 2),
            child: Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 50.0),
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
                Text(
                  'Create Account ',
                  style: TextStyle(color: Constant.primary),
                ),
                SizedBox(
                  height: 19,
                ),
                Padding(
                    padding: const EdgeInsets.only(
                        left: 15.0, right: 15.0, top: 15, bottom: 0),
                    //padding: EdgeInsets.symmetric(horizontal: 15),
                    child: TextFormField(
                      validator: (text) {
                        if (!(text!.isNotEmpty)) {
                          return "Dont Be empty username!";
                        }
                        return null;
                      },
                      style: TextStyle(color: Colors.white),
                      controller: usernameController,
                      decoration: InputDecoration(
                          errorStyle: TextStyle(color: Colors.red),
                          prefixIcon: Icon(
                            Icons.email,
                            color: Constant.primary,
                          ),
                          iconColor: Colors.white,
                          border: OutlineInputBorder(),
                          enabledBorder: const OutlineInputBorder(
                            borderSide: const BorderSide(
                                color: Constant.primary, width: 0.0),
                          ),
                          labelText: 'Username',
                          labelStyle: TextStyle(color: Constant.primary),
                          hintText: 'Enter Your Username'),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 15.0, right: 15.0, top: 15, bottom: 0),
                  //padding: EdgeInsets.symmetric(horizontal: 15),
                  child: TextFormField(
                    
                    validator: (text) {
                        if (!(text!.contains('@')) && text.isNotEmpty) {
                          return "Enter a valid email address!";
                        }
                        return null;
                      },
                    style: TextStyle(color: Colors.white),
                    controller: emailController,
                    decoration: InputDecoration(
                      errorStyle: TextStyle(color: Colors.red),
                      prefixIcon:  Icon(Icons.email,color: Constant.primary,),
                      iconColor: Colors.white,
                        border: OutlineInputBorder(),
                        enabledBorder: const OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Constant.primary, width: 0.0),
                        ),
                        labelText: 'Email',
                        labelStyle: TextStyle(color: Constant.primary),
                        hintText: 'Enter Your Email'),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 15.0, right: 15.0, top: 15, bottom: 0),
                  //padding: EdgeInsets.symmetric(horizontal: 15),
                  child: TextFormField(
                     validator: (text) {
                        if (!(text!.length > 6) && text.isNotEmpty) {
                          return "Enter valid name of more then 6 characters!";
                        }
                        return null;
                      },
                    style: TextStyle(color: Colors.white),
                     obscureText: _obscured1,
                    controller:passwordController,
                    decoration: InputDecoration(
                      errorStyle: TextStyle(color: Colors.red),
                        prefixIcon: Icon(
                          Icons.lock,
                          color: Constant.primary,
                        ),
                        suffixIcon: Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 4, 0),
                          child: GestureDetector(
                            onTap: _toggleObscured1,
                            child: Icon(
                              _obscured1
                                  ? Icons.visibility_rounded
                                  : Icons.visibility_off_rounded,
                              size: 24,
                              color: Constant.primary,
                            ),
                          ),
                        ),
                        iconColor: Colors.white,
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
                        padding: const EdgeInsets.only(
                            left: 15.0, right: 15.0, top: 15, bottom: 0),
                        //padding: EdgeInsets.symmetric(horizontal: 15),
                       child: TextFormField(
                      validator: (text) {
                        if (!(text!.length > 6) && text.isNotEmpty) {
                          return "Enter valid name of more then 6 characters!";
                        }
                        return null;
                      },
                      
                          style: TextStyle(color: Colors.white),
                           obscureText: _obscured2,
                          controller: confirmPasswordController,
                          decoration: InputDecoration(
                            errorStyle: TextStyle(color: Colors.red),
                              prefixIcon: Icon(
                                Icons.lock,
                                color: Constant.primary,
                              ),
                              suffixIcon: Padding(
                                padding: const EdgeInsets.fromLTRB(0, 0, 4, 0),
                                child: GestureDetector(
                                  onTap: _toggleObscured2,
                                  child: Icon(
                                    _obscured2
                                        ? Icons.visibility_rounded
                                        : Icons.visibility_off_rounded,
                                    size: 24,
                                    color: Constant.primary,
                                  ),
                                ),
                              ),
                              iconColor: Colors.white,
                              border: OutlineInputBorder(),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: Constant.primary, width: 0.0),
                              ),
                              labelText: 'Confirm Password',
                              
                              //  errorText: validatePassword(confirmPasswordController.text),
                              labelStyle: TextStyle(color: Constant.primary),
                              hintText: 'Confirm password'),
                        ),
                      ),
                SizedBox(
                  height: 60,
                  width: mSize.width / 3,
                  child: Container(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20.0),
                      child: ElevatedButton(
                        child: Text(
                          'Sign Up ',
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                        onPressed: () {
                          print('Successfully Sign Up ');
                          signInUserWithBackend();
                          //  Navigator.pushNamed(context, '/home');
                        },
                      ),
                    ),
                  ),
                ),
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                //   child: InkWell(
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         Text('--------- Or Sign up With ---------',
                //             style: TextStyle(color: Constant.primary)),
                //       ],
                //     ),
                //   ),
                // ),
                // SizedBox(
                //   height: 5,
                // ),
                //  Padding(
                //    padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 60),
                //    child: Row(
                //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //      children: [
                //       //  ElevatedButton(
                //       //   style: ElevatedButton.styleFrom(
                //       //     primary: Colors.white,
                //       //     onPrimary: Colors.black,
                //       //   ),
                //       //   onPressed: () {
                //       //     // googleLogin();
                //       //     signInWithFacebook();
                          
                //       //   },
                //       //   child: Padding(
                //       //     padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
                //       //     child: Row(
                //       //       mainAxisSize: MainAxisSize.min,
                //       //       mainAxisAlignment: MainAxisAlignment.center,
                //       //       children: const [
                //       //         Image(
                //       //           image: AssetImage("assets/image/facebook_logo.png"),
                //       //           height: 18.0,
                //       //           width: 24,
                //       //         ),
                             
                //       //       ],
                //       //     ),
                //       //   ),
                //       //        ),
                //       ElevatedButton(
                //         style: ElevatedButton.styleFrom(
                //           primary: Colors.white,
                //           onPrimary: Colors.black,
                //         ),
                //         onPressed: () {
                //           print("Google");
                //          _signInWithGoogle();
                //         },
                //         child: Padding(
                //           padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
                //           child: Row(
                //             mainAxisSize: MainAxisSize.min,
                //             mainAxisAlignment: MainAxisAlignment.center,
                //             children: const [
                //               Image(
                //                 image: AssetImage("assets/image/google_logo.png"),
                //                 height: 18.0,
                //                 width: 24,
                //               ),
                //             ],
                //           ),
                //         ),
                //       ),
                //      ],
                //    ),
                //  ),
        
                  // SizedBox(
                  //   height: 50,
                  // ),
                  Container(
                      child: Center(
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 80),
                          child: Text(
                            "Already have account?",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 1.0),
                          child: GestureDetector(
                              onTap: widget.onTap,
                              child: Text(
                                'Log In',
                                style:
                                    TextStyle(fontSize: 14, color: Colors.blue),
                              )),
                        )
                      ],
                    ),
                  ))
              ],
            ),
          ),
        ),
      ));
          }
  }

  String validatePassword(String value) {
  if (!(value.length > 6) && value.isNotEmpty) {
    return "Password should contain more than 6 characters";
  }
  return "";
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
