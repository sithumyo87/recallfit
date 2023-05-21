import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:video_player/video_player.dart';
import 'package:workout/Constant.dart';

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
      body: Column(children: [
        AspectRatio(
          aspectRatio: controller.value.aspectRatio,
          child: ClipRRect(
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(40),
                  bottomLeft: Radius.circular(40)),
              child: VideoPlayer(controller)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Workout Program",style: Constant.buildTitle(25),),
               ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Stack(
              children: [
                ClipRRect( borderRadius: BorderRadius.circular(8.0),child: Image.network("https://images.pexels.com/photos/841130/pexels-photo-841130.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1", fit: BoxFit.cover,width: mSize.width,height: 150,)),
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Chest Workout",style: Constant.buildTitle(17)),
                          Icon(Icons.play_circle_fill_rounded)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
            ],
          ),
        ),
       
      ]),
    );
  }
}
