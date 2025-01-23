import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:gif/gif.dart';
import 'package:shimmer/shimmer.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Workout_play.dart';
import 'package:workout/api/apilink.dart';
import 'package:workout/util/Loading.dart';
import 'package:http/http.dart' as http;
import 'package:workout/widget/shimmer_list.dart';

import '../model/workout.dart';

class WorkoutDetail extends StatefulWidget {
  final int? trainingCat;
  const WorkoutDetail({super.key, required this.trainingCat});

  @override
  State<WorkoutDetail> createState() => _WorkoutDetailState();
}

class _WorkoutDetailState extends State<WorkoutDetail>  with TickerProviderStateMixin {
  bool isLoading = true;
  TextEditingController controller = new TextEditingController();

  List<dynamic> workouts = [];
  int? checkTraining;
  @override
  void initState() {
    GifController _controller = GifController(vsync:this);
    super.initState();
    getFormData("");
    print(widget.trainingCat);
    print("Hi");
  }

  void getFormData(String? searchText) async {
    try {
      var url = Uri.parse(
          '${apiPath}/training/${widget.trainingCat}/$searchText');
      print('get list url $url');
      // if(searchText != null){
      //   url += "";
      // }
      http.Response response = await http.get(url);
      print('repsone $response');
      var data = jsonDecode(response.body); 
      print(data);

      if (data['status'] == true) {
        setState(() {
          workouts = (data['workouts'] as List<dynamic>)
              .map((d) => Workout.fromJson(d))
              .toList();
          print(workouts.length);
          print("Got iT");
    
        });
         setState(() {
          isLoading = false;
        });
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

  String query = '';

  void onQueryChanged(String newQuery) {
    setState(() {
      query = newQuery;
    });
  }

  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    
    
    return Scaffold(
        appBar: AppBar(
          title:  Text(Constant.trainingCat(widget.trainingCat.toString())),
          backgroundColor: Constant.primary, // appbar color.
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: isLoading ? const ShimmerList():  Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    new Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: new Card(
                        child: new ListTile(
                          leading: new Icon(Icons.search),
                          title: new TextField(
                            controller: controller,
                            decoration: new InputDecoration(
                                fillColor: Color.fromARGB(255, 77, 75, 75),
                                hintText: 'Search',
                                border: InputBorder.none),
                            onChanged: onSearchTextChanged,
                            onSubmitted: (value){
                              getFormData(value);
                            },
                          ),
                          iconColor: Constant.primary,
                          trailing: new IconButton(
                            icon: new Icon(Icons.cancel),
                            onPressed: () {
                              controller.clear();
                              onSearchTextChanged('');
                              getFormData("");
                            },
                            
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                  
                    workouts.length > 0
                        ? new Expanded(
                            child: _searchResult.length != 0 ||
                                    controller.text.isNotEmpty
                                ? new ListView.builder(
                                    itemCount: _searchResult.length,
                                    itemBuilder: (context, i) {
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 12),
                                        child: workoutWidget(
                                            _searchResult[i].name.toString(),
                                            '${imagePath}${_searchResult[i].image}',
                                            Constant.trainingCat(
                                                _searchResult[i]
                                                    .training_id
                                                    .toString()),
                                            1,
                                            _searchResult[i].id.toString(),
                                            _searchResult[i].video.toString()),
                                      );
                                    },
                                  )
                                : new ListView.builder(
                                    itemCount: workouts.length,
                                    itemBuilder: (context, index) {
                                      print(
                                          '${imagePath}${workouts[index]!.image}');
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 12),
                                        child: workoutWidget(
                                            workouts[index]!.name,
                                            '${imagePath}${workouts[index]!.image}',
                                            Constant.trainingCat(
                                              workouts[index]!.training_id,
                                            ),
                                            1,
                                            workouts[index].id.toString(),
                                            workouts[index]!.video.toString()),
                                      );
                                    },
                                  ),
                          )
                        : Center(
                            child: Text("Coming Soon",
                                textAlign: TextAlign.center,
                                style: Constant.buildTitle(30))),
                  ],
                ),
              )
       );
  }

  onSearchTextChanged(String text) async {
    _searchResult.clear();
    if (text.isEmpty) {
      setState(() {});
      return;
    }

    workouts.forEach((workoutDetail) {
      if (workoutDetail.name.toUpperCase().contains(text) ||
          workoutDetail.name.toLowerCase().contains(text))
        _searchResult.add(workoutDetail);
    });

    setState(() {});
  }

  List<Workout> _searchResult = [];
  // List<Workout> _workoutDetails = [];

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

  Widget workoutWidget(
      String singer, String image, String trainingCat, num no1,String id,String video) {
        print('THis is id ${id}' );
        // print('This is image ${image}')
    Object result  = no1 > 10 ? "0${no1.toString()}" : no1;
    num no = no1 + 1;
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => WorkoutPlay(trainingCat: widget.trainingCat,id: int.parse(id),video:video)));

      },
      child: Row(
        children: [
          //  Text(no.toString(),style:TextStyle(fontSize: 15,color:Colors.white)),
          Expanded(
              child: ListTile(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(width: 2),
                    borderRadius: BorderRadius.circular(10), //<-- SEE HERE
                  ),
                  tileColor: Colors.grey[800],
                  title: Text(singer,
                      style: TextStyle(
                          fontSize: 17,
                          color: Colors.white,
                          fontWeight: FontWeight.bold)),
                  subtitle: Text(trainingCat,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white70,
                      )),
                  leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/image/logo.png',
                        width: 50,
                        height: 50,
                      )),
                  // leading: Text(no.toString(),style:TextStyle(fontSize: 15,color:Colors.white)),
                  trailing: Icon(
                    Icons.play_circle_filled_sharp,
                    color: Colors.white,
                    size: 30,
                  ))),
        ],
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
}
