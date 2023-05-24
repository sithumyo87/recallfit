import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:video_player/video_player.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/Page/Category_card.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late VideoPlayerController controller;

  @override
  void initState() {
    loadVideoPlayer();
    super.initState();
  }

  loadVideoPlayer() {
    controller =
        VideoPlayerController.network('https://www.fluttercampus.com/video.mp4')
          ..setLooping(true);
    controller.addListener(() {
      setState(() {});
    });
    controller.initialize().then((value) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.setVolume(0);
        controller.pause();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      bottomNavigationBar: BottomNav(selectedIndex: 0),
      body: Column(children: [
        AspectRatio(
          aspectRatio: controller.value.aspectRatio,
          child: ClipRRect(
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(40),
                  bottomLeft: Radius.circular(40)),
              child: VideoPlayer(controller)),
        ),
        SizedBox(
          height: 20,
        ),
        Text(
          "Workout Program",
          style: Constant.buildTitle(25),textAlign: TextAlign.start,
        ),

 Expanded(child: GridView.count(crossAxisCount: 2,childAspectRatio: 1,crossAxisSpacing: 0,mainAxisSpacing: 20,children: [
         CategoryCard(svgSrc: "assets/image/gym.svg",title: "Workout",press:'/workout'
          
         ,),
          CategoryCard(svgSrc: "assets/image/Hamburger.svg",title: "Diet",press:'/'),
          //  CategoryCard(svgSrc: "assets/image/.svg",title: "Meditation",press: (){}),
        CategoryCard(svgSrc: "assets/image/yoga.svg",title: "Yoga",press:'/'),
        ],)),
      ]),
    );
  }
}
