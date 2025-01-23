import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter/material.dart';
import 'package:workout/Constant.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  TextEditingController emailController = TextEditingController();
   @override
  Widget build(BuildContext context) {
     var mSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(""),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Forget Password", style: Constant.buildTitle(25),),
            Text("Please Add Correct Email when U Register the app cause the link will send to your email.",style: TextStyle(color: Colors.grey,letterSpacing: 1,fontSize: 12),),
             formWiget("Email ", emailController, Icons.email,
                'Email', 'Enter Your Email'),
            // SizedBox(height: 10,),
             Row(
              mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 SizedBox(
                  height: 60,
                  width: mSize.width / 3,
                  child: Container(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20.0),
                      child: ElevatedButton(
                        child: Text(
                          'Send',
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                        onPressed: () {
                          // signInUserWithBackend();
                          print('Successfully log in ');
                          showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text("Successfully!Please Check to Your Email!"),
                                  // content: Text(content),
                                  actions: <Widget>[
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text("Done"),
                                    )
                                  ],
                                );
                              });
                              setState(() {
                            //<-- Clear at the end
                            emailController.clear();
                           
                            // ge.clear();
                          });
                        },
                      ),
                    ),
                  ),
            ),
               ],
             ),
            // Padding(
          ]
        )),);}

        Widget formWiget(String name, TextEditingController textController, icon,
      [labelText, hintTxt]) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: TextFormField(
        // keyboardType: TextInputType.text,
        controller: textController,
        decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: Constant.primary,
            ),
            border: OutlineInputBorder(),
            enabledBorder: const OutlineInputBorder(
              borderSide: const BorderSide(color: Constant.primary, width: 0.0),
            ),
            labelText: labelText,
            labelStyle: TextStyle(color: Constant.primary),
            hintText: hintTxt),
        style: TextStyle(fontSize: 14, color: Colors.white),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Pls Add ${name}။";
          }
        },
      ),
    );
  }
}