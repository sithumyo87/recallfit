import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';
import 'package:workout/Auth/auth_page.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Get_started.dart';
import 'package:workout/Page/Home.dart';
import 'package:workout/provider/LocaleProvider.dart';
import 'package:workout/util/Loading.dart';
import 'package:country_flags/country_flags.dart';

class Language extends StatefulWidget {
  const Language({super.key});

  @override
  State<Language> createState() => _LanguageState();
}

class _LanguageState extends State<Language> {
  @override
  void initState() {
    super.initState();
  }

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
                image: AssetImage('assets/image/langphoto.jpg'), fit: BoxFit.cover)),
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
                      Align(alignment: Alignment.center,child: Text("Choose Your Language",style: Constant.buildTitle(35),)),
                  SizedBox(height: mSize.height/6,),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                      Column(
                        children: [
                          InkWell(
                            onTap: (){
                              context.read<LocaleProvider>().setMyanmar();
                              Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => GetStarted()));
                            },
                            child: CountryFlags.flag(
                                  'MM',
                                  height: 80,
                                  width: 100,
                                  borderRadius: 10,
                                ),
                          ),
                              Text("မြန်မာ",style: TextStyle(fontFamily: 'Padauk',fontSize: 25,color: Colors.white,fontWeight: FontWeight.bold))
                        ],
                      ),
                          SizedBox(width: 30,),
                          Column(
                            children: [
                              InkWell(
                                onTap: (){
                                  context.read<LocaleProvider>().setMyanmar();
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => GetStarted()));
                                },
                                child: CountryFlags.flag(
                                  'GB',
                                  height: 80,
                                  width: 100,
                                  borderRadius: 10,
                                ),
                              ),
                              Text(
                                "English",
                                style: Constant.buildTitle(25),
                              )
                            ],
                          ),
                      ],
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
  Widget refreshBut() {
    return ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, "/");
        },
        child: Text("Try Again"));
  }
  }