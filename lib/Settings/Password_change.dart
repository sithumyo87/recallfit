import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/api/apilink.dart';
import 'package:workout/util/Loading.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class PasswordChange extends StatefulWidget {
  const PasswordChange({super.key});

  @override
  State<PasswordChange> createState() => _PasswordChangeState();
}

class _PasswordChangeState extends State<PasswordChange> {
  final passwordController = TextEditingController();
  final confirmpasswordController = TextEditingController();
  final currentPasswordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
   final textFieldFocusNode = FocusNode();
   bool isLoading =false;
    String? userId;
  @override
  void initState() {
    // accountUpdate();
    super.initState();
    getUserData();
  }

  

void getUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = prefs.getInt("id").toString();
      // print("this is accou")
    });
  }
  void _changePassword(String currentpassword,String newPassword) async {
    try{
      if(passwordController.text == confirmpasswordController.text){
          // print(userId);
        var response = await http.post(

            // ignore: unnecessary_brace_in_string_interps
            Uri.parse('${apiPath}/passUpd/${userId}'),
            body: {
              "old_password" : currentPasswordController.text,
              'new_password': passwordController.text,
            });

        if (response.statusCode == 200) {
          var data = jsonDecode(response.body);
          showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text("Successfully Updated"),
                  // content: Text(content),87654321
                  actions: <Widget>[
                    TextButton(
                      onPressed: () {
                         
                        Navigator.pop(context);
                        setState(() {
                          isLoading = false;
                        });
                      },
                      child: Text("Done"),
                    )
                  ],
                );
              });
        } else {
          Navigator.pop(context);
          showAlertDialog('wrong credentials!', context);
          print('failed');
        }
      }
    } catch (e) {
      Navigator.pop(context);
      print(e.toString());
    }
  }

  // void _changePassword(String currentpassword,String newPassword) async {
  //   FirebaseAuth auth = FirebaseAuth.instance;
  //       final User? user = auth.currentUser;
  //   String? email = auth.currentUser!.email;

  //   try {
      
  //       if (passwordController.text == confirmpasswordController.text) {
  //         UserCredential userCredential =
  //         await FirebaseAuth.instance.signInWithEmailAndPassword(
  //       email: email.toString(),
  //       password: currentpassword,
  //     );

  //     user!.updatePassword(newPassword).then((_) {
  //       showDialog(
  //           context: context,
  //           builder: (BuildContext context) {
  //             return AlertDialog(
  //               title: Text("Successfully changed password"),
  //               // content: Text(content),
  //               actions: <Widget>[
  //                 TextButton(
  //                   onPressed: () {
  //                     Navigator.pop(context);
  //                   },
  //                   child: Text("Done"),
  //                 )
  //               ],
  //             );
  //           });
  //       setState(() {
  //         isLoading = false;
  //       });
  //       print("Successfully changed password");
  //     }).catchError((error) {
  //       showDialog(
  //           context: context,
  //           builder: (BuildContext context) {
  //             return AlertDialog(
  //               title: Text(error.toString()),
  //               // content: Text(content),
  //               actions: <Widget>[
  //                 TextButton(
  //                   onPressed: () {
  //                     isLoading = false;
  //                     Navigator.pop(context);
  //                   },
  //                   child: Text("Done"),
  //                 )
  //               ],
  //             );
  //           });
  //           setState(() {
  //           isLoading = false;
  //         });
  //       print("Password can't be changed" + error.toString());
  //       //This might happen, when the wrong password is in, the user isn't found, or if the user hasn't logged in recently.
  //     });
  //       }
  //   } on FirebaseAuthException catch (e) {
  //     if (e.code == 'user-not-found') {
  //       showDialog(
  //           context: context,
  //           builder: (BuildContext context) {
  //             return AlertDialog(
  //               title: Text('No user found for that email.'),
  //               // content: Text(content),
  //               actions: <Widget>[
  //                 TextButton(
  //                   onPressed: () {
  //                     Navigator.pop(context);
  //                   },
  //                   child: Text("Done"),
  //                 )
  //               ],
  //             );
  //           });
  //           setState(() {
  //         isLoading = false;
  //       });
  //       print('No user found for that email.');
  //     } else if (e.code == 'wrong-password') {
  //        showDialog(
  //           context: context,
  //           builder: (BuildContext context) {
  //             return AlertDialog(
  //               title: Text('Wrong password .'),
  //               // content: Text(content),
  //               actions: <Widget>[
  //                 TextButton(
  //                   onPressed: () {
  //                     Navigator.pop(context);
  //                   },
  //                   child: Text("Done"),
  //                 )
  //               ],
  //             );
  //           });
  //           setState(() {
  //         isLoading = false;
  //       });
  //       print('Wrong password provided for that user.');
  //     }
  //   }
  // }

  bool _obscured1 = true;
  bool _obscured2 = true;
  bool _obscured3 = true;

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

  void _toggleObscured3() {
    setState(() {
      _obscured3 = !_obscured3;
      if (textFieldFocusNode.hasPrimaryFocus)
        return; // If focus is on text field, dont unfocus
      textFieldFocusNode.canRequestFocus =
          false; // Prevents focus if tap on eye
    });
  }
  @override
  Widget build(BuildContext context) {
    // TextEditingController passwordController = TextEditingController();
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      bottomNavigationBar: BottomNav(selectedIndex: 0),
      appBar: AppBar(
        elevation: 0,
        leading: BackButton(color: Colors.white),
        backgroundColor: Constant.primary,
      ),
      body: Form(
        key: _formKey,
        child: isLoading ? Center(child: CircularProgressIndicator()) : Column(
                children: [
                  Container(
                    width: mSize.width,
                    height: 100,
                    decoration: new BoxDecoration(
                      // borderRadius: new BorderRadius.circular(16.0),
                      color: Constant.primary,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 20),
                      child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Text(
                            "Password Settings",
                            style: TextStyle(color: Colors.white, fontSize: 24),
                          )),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin:
                          EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                      child: ListView(
                        children:
                            ListTile.divideTiles(context: context, tiles: [
                          Text(
                            'password Change'.toUpperCase(),
                            style: TextStyle(
                                color: Colors.blueGrey,
                                fontSize: 13,
                                fontWeight: FontWeight.bold),
                          ),
                          formWiget(
                              "Current password",
                              currentPasswordController,
                              _obscured1,
                              _toggleObscured1),
                          formWiget("New password", passwordController,
                              _obscured2, _toggleObscured2),
                          formWiget(
                              "Confirm password",
                              confirmpasswordController,
                              _obscured3,
                              _toggleObscured3),
                          actionButton(context),
                        ]).toList(),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget formWiget(String name, TextEditingController textController,bool obscureText, VoidCallback toogle,
      [hintTxt]) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: TextFormField(
        validator: (text) {
          if (!(text!.length > 6) && text.isNotEmpty) {
            return "Enter valid password of more then 6 characters!";
          }
          return null;
        },
        obscureText: obscureText,
        controller: textController,
        decoration: InputDecoration(
          errorStyle: TextStyle(color: Colors.red),
            prefixIcon: Icon(
              Icons.lock,
              color: Constant.primary,
            ),
            suffixIcon: Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 4, 0),
              child: GestureDetector(
                onTap: toogle,
                child: Icon(
                  obscureText
                      ? Icons.visibility_rounded
                      : Icons.visibility_off_rounded,
                  size: 24,
                  color: Constant.primary,
                ),
              ),
            ),
            border: OutlineInputBorder(),
            enabledBorder: const OutlineInputBorder(
              borderSide: const BorderSide(color: Constant.primary, width: 0.0),
            ),
            labelText: name,
            labelStyle: TextStyle(color: Constant.primary),
            hintText: 'Enter ${name}'),
         style: TextStyle(color: Colors.white),
      ),
    );
  }

  Widget actionButton(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
            onPressed: () {
              goToBack();
            },
            style: ElevatedButton.styleFrom(
                primary: Colors.black38,
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7)),
            child: Text("Back", style: TextStyle(fontSize: 15))),
        SizedBox(
          width: 10,
        ),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
                primary: Constant.primary,
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7)),
            onPressed: () async {
              isLoading = true;
              _changePassword(currentPasswordController.text,passwordController.text);
              // startLoading();
             
              setState(() {
                //<-- Clear at the end
                FocusScope.of(context).unfocus();
                passwordController.clear();
                confirmpasswordController.clear();
                currentPasswordController.clear();
              });
            },
            child: Text(
              "Update",
              style: TextStyle(fontSize: 15),
            )),
      ],
    );
  }

  void goToBack() {
    Navigator.of(context).pop();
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
