import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Auth/auth_page.dart';
import 'package:workout/Constant.dart';
import 'package:workout/util/Loading.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
     body:  FutureBuilder(
            future: Constant.buildText(),
            builder: (BuildContext context, AsyncSnapshot snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
               return Loading();
              } else {
               return Container(
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/image/gymintro.jpg"), fit: BoxFit.cover)),
                child: Padding(
                  padding:EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 30,),
                      Image.asset('assets/image/logo.png',width: 80,height: 80),
                      SizedBox(
                height: 10,
              ),
                      Text("Welcome to Recallfit",style: TextStyle(fontFamily: 'Oswald',fontSize: 16,color: Constant.primary),),
                  SizedBox(height: 7,),
                  RichText(
                text: TextSpan(
                  // style: DefaultTextStyle.of(context).style,
                  children: [
                    TextSpan(
                      text: 'Your Ultimate Path to  ',
                      style: TextStyle(fontFamily: 'Oswald', fontSize: 43,fontWeight:FontWeight.bold),
                    ),
                    TextSpan(
                      text: 'Health ',
                      style: TextStyle(fontFamily: 'Oswald', fontSize: 40,backgroundColor: Constant.primary,
                          fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: 'and ',
                      style: TextStyle(fontFamily: 'Oswald', fontSize: 43,
                          fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: 'Fitness',
                      style: TextStyle(fontFamily: 'Oswald', fontSize: 40,
                          backgroundColor: Constant.primary,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
                      Expanded(
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              SizedBox(
                                width: mSize.width/2.5,
                                child: InkWell(
                                  
                                  child: ElevatedButton(
                                                    child: Text("Sign up".toUpperCase(),
                                                        style: TextStyle(fontSize: 14)),
                                                    style: ButtonStyle(
                                                        foregroundColor:
                                    MaterialStateProperty.all<Color>(Colors.white),
                                                        backgroundColor:
                                    MaterialStateProperty.all<Color>(Constant.primary),
                                                        shape:
                                    MaterialStateProperty.all<RoundedRectangleBorder>(
                                        RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(18.0),
                                            side: BorderSide(color: Constant.primary)))),
                                                    onPressed: () =>Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const AuthPage(typeSign:"Signup")),
  )),
                                ),
                              ),
                                            SizedBox(
                          width: mSize.width / 2.5,
                          child: ElevatedButton(
                          child: Text("Sign In".toUpperCase(),
                              style: TextStyle(fontSize: 14)),
                          style: ButtonStyle(
                              foregroundColor:
                                  MaterialStateProperty.all<Color>(Colors.white),
                              backgroundColor:
                                  MaterialStateProperty.all<Color>(
                                    Colors.transparent),
                              shape:
                                  MaterialStateProperty.all<RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(18.0),
                                          side: BorderSide(color: Constant.primary)))),
                          onPressed: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const AuthPage(typeSign:"login")),
                                      )),
                                            )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height:20,
                      )
                    ],
                  ),
                ),
    );
              }
            },
          ),
    );
  }
}