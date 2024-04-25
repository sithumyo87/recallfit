import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:video_player/video_player.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/chew_list_item.dart';
import 'package:workout/util/Loading.dart';

class WorkoutPlay extends StatefulWidget {
  const WorkoutPlay({super.key});

  @override
  State<WorkoutPlay> createState() => _WorkoutPlayState();
}

class _WorkoutPlayState extends State<WorkoutPlay> {
  late VideoPlayerController controller;
  bool isLoading = true;
  

  @override
  void initState() {
    loadVideoPlayer();
    super.initState();
  }

  

  loadVideoPlayer() async {
    controller = VideoPlayerController.asset(
        'assets/video/test.mp4');
    controller.addListener(() {
      setState(() {});
    });
    controller.initialize().then((value) {
      setState(() {});
    });
    controller.setLooping(true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // mutes the video
      controller.setVolume(0);
      // Plays the video once the widget is build and loaded.
      controller.play();
    });
    setState(() {
      isLoading = false; //setting state to false after data loaded
      print("Hello I am loaded");
    });
  }

  

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const CircularProgressIndicator()
        : Scaffold(
        bottomNavigationBar: BottomNav(selectedIndex: 1),
        appBar: AppBar(
          title: Text("Workout Program"),
          backgroundColor: Constant.primary, // appbar color.
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            SizedBox(
              height: 20,
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                AspectRatio(
                  aspectRatio: controller.value.aspectRatio,
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: VideoPlayer(controller)),
                ),
                // Center(
                //   child: controller.value.isPlaying == true
                //       ? Visibility(
                //           visible: true,
                //           child: InkWell(
                //             onTap: () {
                //               controller.pause();
                //             },
                //             child: CircleAvatar(
                //               radius: 30,
                //               backgroundColor: Color.fromARGB(153, 34, 33, 33),
                //               child: Icon(
                //                   controller.value.isPlaying == true
                //                       ? Icons.pause
                //                       : Icons.play_arrow,
                //                   size: 26,
                //                   color: Colors.blue),
                //             ),
                //           ),
                //         )
                //       : Visibility(
                //           visible: true,
                //           child: InkWell(
                //             onTap: () {
                //               controller.play();
                //             },
                //             child: CircleAvatar(
                //               radius: 30,
                //               backgroundColor: Colors.white60,
                //               child: Icon(
                //                   controller.value.isPlaying == true
                //                       ? Icons.pause
                //                       : Icons.play_arrow,
                //                   size: 26,
                //                   color: Colors.blue),
                //             ),
                //           ),
                //         ),
                // ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Incline Chest Bench",style: Constant.buildTitle(25),),
                  SizedBox(height: 15,),
                  Text("Step 1: Lie Adds two new properties, tileColor and selectedTileColor respectively to change the tile color of Li \n \nStep 2: Lie Adds two new properties, tileColor and selectedTileColor respectively to change the tile color of Li",style: TextStyle(color: Colors.white),)
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
        
          ]),
        ));
  }
  
  
}
