import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:video_player/video_player.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/Page/Category_card.dart';
import 'package:workout/model/user_model.dart';
import 'package:workout/net/firebase.dart';
import 'package:workout/util/Loading.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final FirebaseAuth auth = FirebaseAuth.instance;
  bool isLoading = true;
  late VideoPlayerController controller;
 
  @override
  void initState() {
    getData();
    // loadVideoPlayer();
    loadData();
    super.initState();
  }

  void signUserOut(){
    FirebaseAuth.instance.signOut();
  }

  // loadVideoPlayer() {
  //   controller =
  //       VideoPlayerController.network('https://www.fluttercampus.com/video.mp4')
  //         ..setLooping(true);
  //   controller.addListener(() {
  //     setState(() {});
  //   });
  //   controller.initialize().then((value) {
  //     WidgetsBinding.instance.addPostFrameCallback((_) {
  //       controller.setVolume(0);
  //       controller.pause();
  //     });
  //   });
  // }

  loadData() {
    
    //somecode to load data
    if (mounted) {
    setState(() {
      isLoading = false; //setting state to false after data loaded
      print("Hello I am loaded");
    });
    }
  }

  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return  Scaffold(
            bottomNavigationBar: BottomNav(selectedIndex: 0),
            body: Padding(
              padding: const EdgeInsets.only(top: 40, left: 20, right: 20),
              child:Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/image/profile.png',
                                width: 30,
                                height: 30,
                                color: Constant.primary,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Welcome Back',
                                      style: TextStyle(
                                          fontSize: 8, color: Constant.primary),
                                    ),
                                    Text(
                                      auth.currentUser!.displayName ??
                                  'Unknown user',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                          color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          // InkWell(
                          //     onTap: () {
                          //       Navigator.pushNamed(context, '/setting');
                          //       print("Hello");
                          //     },
                          //     child: Container(
                          //       width: 50,
                          //       height: 50,
                          //       child: Icon(
                          //         Icons.settings,
                          //         color: Constant.primary,
                          //         size: 25,
                          //       ),
                          //     )),
                              GestureDetector(
                              onTap: () {
                                signUserOut();
                                print("Hello");
                              },
                              child: Container(
                                width: 50,
                                height: 50,
                                child: Icon(
                                  Icons.logout,
                                  color: Constant.primary,
                                  size: 25,
                                ),
                              ))
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Text(
                      "Today Workout Trend".toUpperCase(),
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Constant.primary),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Stack(
                      children: [
                        ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Constant.imageLoadingNetwork(
                                'https://t4.ftcdn.net/jpg/03/17/72/47/360_F_317724775_qHtWjnT8YbRdFNIuq5PWsSYypRhOmalS.jpg')),
                        Positioned.fill(
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 25, horizontal: 20),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(30.0)),
                                    primary: Constant.primary),
                                child: Text(
                                  'View Program ',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 12),
                                ),
                                onPressed: () {
                                  print('Successfully log in ');
                                  Navigator.pushNamed(context, '/home');
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Workout Activities".toUpperCase(),
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Constant.primary),
                        ),
                        InkWell(
                          onTap: () => Navigator.pushNamed(context, '/workout'),
                          child: Text(
                            'Click here',
                            style: TextStyle(
                                decoration: TextDecoration.underline,
                                color: Constant.primary,
                                fontSize: 12),
                          ),
                        )
                      ],
                    ),
                    Expanded(
                        child: GridView.count(
                      crossAxisCount: 2,
                      childAspectRatio: 1,
                      crossAxisSpacing: 0,
                      mainAxisSpacing: 20,
                      children: [
                        CategoryCard(
                          svgSrc: "assets/image/gym.svg",
                          title: "Workout",
                          press: '/workout',
                        ),
                        CategoryCard(
                            svgSrc: "assets/image/Hamburger.svg",
                            title: "Diet",
                            press: '/'),
                        //  CategoryCard(svgSrc: "assets/image/.svg",title: "Meditation",press: (){}),
                        CategoryCard(
                            svgSrc: "assets/image/yoga.svg",
                            title: "Yoga",
                            press: '/'),
                      ],
                    )),
                  ])
            ),
          );
  }

  
}
