// import 'package:chewie/chewie.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/src/widgets/framework.dart';
// import 'package:flutter/src/widgets/placeholder.dart';
// import 'package:video_player/video_player.dart';

// class ChewListItem extends StatefulWidget {
//   final VideoPlayerController videoPlayerController;
//   final bool looping;
//   const ChewListItem({required this.videoPlayerController,required this.looping,Key? key,}):super(key: key);

//   @override
//   State<ChewListItem> createState() => _ChewListItemState();
// }

// class _ChewListItemState extends State<ChewListItem> {

//    late ChewieController _chewieController;
//    @override
//   void initState(){
//     super.initState();
//     _chewieController =ChewieController(videoPlayerController: VideoPlayerController.asset('assets/video/test.mp4'),aspectRatio: 16/9,autoInitialize: true,looping: true,errorBuilder: (context,errorMessage){
//       return Center(
//         child: Text(errorMessage,
//         style: TextStyle(color: Colors.white),),
//       );
//     },);
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Padding(padding: const EdgeInsets.all(8),
//     child: Chewie(controller: _chewieController));
//   }

//   @override
//   void dispose(){
//     super.dispose();
//     widget.videoPlayerController.dispose();
//     _chewieController.dispose();
//   }
// }

