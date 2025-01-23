import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:gif/gif.dart';
import 'package:video_player/video_player.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/api/apilink.dart';
import 'package:workout/chew_list_item.dart';
import 'package:workout/util/Loading.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:http/http.dart' as http;

import '../model/workout.dart';

class WorkoutPlay extends StatefulWidget {
  final int? trainingCat;
  final int? id;
  final String video;
  const WorkoutPlay(
      {super.key,
      required this.trainingCat,
      required this.id,
      required this.video});

  @override
  State<WorkoutPlay> createState() => _WorkoutPlayState();
}

class _WorkoutPlayState extends State<WorkoutPlay> {
  // late VideoPlayerController controller;
  // YoutubePlayerController? _controller;
  bool isLoading = true;

  var workout;
  var workoutVd;

  @override
  void initState() {
    super.initState();
    // print(widget.video);
    // print('This is id from ${widget.id}');
    getFormData();
    if(widget.video == ""){
        workoutVd =
          'http://recallfit.xrobutness.com.z236126-tq17e5.ps04.zwhhosting.com/workout/1.gif';
    }else{
        workoutVd =
          'http://recallfit.xrobutness.com.z236126-tq17e5.ps04.zwhhosting.com/workout/${widget.video}';
    }
   
    // _controller = YoutubePlayerController(
    //   initialVideoId:
    //        widget.video, // https://www.youtube.com/watch?v=Tb9k9_Bo-G4
    //   flags: YoutubePlayerFlags(
    //     autoPlay: true,
    //     mute: true,
    //     isLive: false,
    //     loop: true,
    //     hideControls: true,
    //     forceHD: true,
    //     hideThumbnail: true,
    //     // controlsVisibleAtStart: false,
    //     // disableDragSeek: true,
    //     // useHybridComposition: true,
    //     // startAt: 1

    //   ),
    // );
  }

  void getFormData() async {
    try {
      var url = Uri.parse(
          '${apiPath}/training_play/${widget.trainingCat}/${widget.id}');
      print('get list url $url');
      http.Response response = await http.get(url);
      print('repsone $response');
      var data = jsonDecode(response.body);
      print(data);

      if (data['status'] == true) {
        setState(() {
          workout = data['workout'];
          workoutVd = data['workout']['video'];
          print(workout);
          isLoading = false;
        });
        stopLoading();
      } else {
        stopLoading();
        showAlertDialog(
          data['title'],
          data['message'],
          context,
        );
      }
    } on SocketException catch (e) {
      stopLoading();
      showAlertDialog(
          'Connection timeout!',
          'Error occured while Communication with Server. Check your internet connection',
          context);
      print('check token error $e');
    }
  }
  // @override
  // void initState() {
  //   loadVideoPlayer();
  //   super.initState();
  // }

  // loadVideoPlayer() async {
  //   controller =
  //   // VideoPlayerController.network(
  //       // 'https://youtu.be/LR0ac5Y5aDM');
  //       VideoPlayerController.networkUrl(Uri.parse(
  //       'https://youtu.be/C6TO9DzloDI?list=RDC6TO9DzloDI'));
  //   controller.addListener(() {
  //     setState(() {});
  //   });
  //   controller.initialize().then((value) {
  //     setState(() {});
  //   });
  //   controller.setLooping(true);
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     // mutes the video
  //     controller.setVolume(0);
  //     // Plays the video once the widget is build and loaded.
  //     controller.play();
  //   });
  //   setState(() {
  //     isLoading = false; //setting state to false after data loaded
  //     print("Hello I am loaded");
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    // return
    // YoutubePlayerBuilder(
    //   player: YoutubePlayer(
    //     controller: _controller!,
    //     showVideoProgressIndicator: false,
    //     progressIndicatorColor: Colors.amber,
    //     progressColors: ProgressBarColors(
    //       playedColor: Colors.amber,
    //       handleColor: Colors.amberAccent,
    //     ),
    //     bottomActions: [],
    //   ),
    //   builder: (context, player) {
    //     return Scaffold(
    //       appBar: AppBar(
    //         title: const Text("Workout Play"),
    //       ),
    //       body: isLoading
    //           ? Center(child: CircularProgressIndicator())
    //           : Column(
    //         children: [
    //           Stack(

    //             children: [
    //               Container(height: 250, child: player),
    //               new Container(width: mSize.width,height: 50,decoration:new BoxDecoration(color: Colors.black),),
    //               Positioned(
    //                 top: 200,
    //                 right: 0,
    //                 child: Container(
    //                   width: mSize.width/3,
    //                   height: 70,
    //                   decoration: new BoxDecoration(color: Colors.black),
    //                 ),
    //               ),
    //               // Text("hello",style: ,)

    //             ],
    //           ),
    //           SizedBox(
    //             height: 10,
    //           ),
    //           Padding(
    //             padding:
    //                 const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    //             child: Column(
    //               crossAxisAlignment: CrossAxisAlignment.start,
    //               children: [
    //                 Text(
    //                   workout?['name'] ?? "",
    //                   style: Constant.buildTitle(25),
    //                 ),
    //                 SizedBox(
    //                   height: 15,
    //                 ),
    //                 Html(data:""" ${workout?['description']} """,
    //                    style: {
    //                   "body": Style(
    //                     color: Colors.white
    //                   ),
    //                 }),
    //               ],
    //             ),
    //           ),
    //           SizedBox(
    //             height: 10,
    //           ),
    //         ],
    //       ),
    //     );
    //   },
    // );
    return Scaffold(
      appBar: AppBar(
        title: const Text("Workout Play"),
      ),
      body: // getFormData();
          SingleChildScrollView(
            child: Column(
              children: [
                Gif(
                  fps: 10,
                  autostart: Autostart.loop,
                  placeholder: (context) =>
                  const Center(child: CircularProgressIndicator()),
                  image:  NetworkImage(workoutVd!),
                ),
                 Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        workout?['name'] ?? "",
                        style: Constant.buildTitle(25),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Html(data:""" ${workout?['description']} """,
                         style: {
                        "body": Style(
                          color: Colors.white,
                          fontSize: FontSize.large,
                        ),
                      }),
                    ],
                  ),
                 )
              ],
              
            ),
          ),
      
    );
  }

  void stopLoading() {
    if (this.mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  void showAlertDialog(String title, String content, BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(title),
            content: Text(content),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('CLOSE'),
              )
            ],
          );
        });
  }
}
