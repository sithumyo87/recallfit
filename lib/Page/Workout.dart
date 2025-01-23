import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/Page/Workout_detail.dart';
import 'package:workout/util/Loading.dart';

class Workout extends StatefulWidget {
  const Workout({super.key});

  @override
  State<Workout> createState() => _WorkoutState();
}

class _WorkoutState extends State<Workout> {

  List category = ['Chest','Back','Shoulder','leg','Bicep','Tricep'];
  final imageUrls = <String>[
    "https://images.unsplash.com/photo-1584466977773-e625c37cdd50?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=387&q=80",
             
              
                  "https://images.unsplash.com/photo-1605296867424-35fc25c9212a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80",
          
                  "https://cdn.muscleandstrength.com/sites/default/files/field/feature-wide-image/workout/3-week-shoulder-workout-wide.jpg",
            
                  "https://images.unsplash.com/photo-1581009146145-b5ef050c2e1e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80",
             
                  "https://images.unsplash.com/photo-1507398941214-572c25f4b1dc?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=773&q=80",
          
                  "https://images.unsplash.com/photo-1577221084712-45b0445d2b00?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=398&q=80",
             
                  "https://images.unsplash.com/photo-1574680178050-55c6a6a96e0a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=869&q=80",
                  
  ];
  late Future<List<String>> futureNumbersList;

@override
  void didChangeDependencies() async {
    super.didChangeDependencies();

    if (imageUrls.isNotEmpty) {
      for (var url in imageUrls) {
        await precacheImage(NetworkImage(url), context);
      }
    }
  }
  @override
  void initState() {
    super.initState();
    futureNumbersList = NumberGenerator().slowNumbers();
  }
  @override
  Widget build(BuildContext context) {
    
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      bottomNavigationBar: BottomNav(selectedIndex: 1),
      appBar: AppBar(
        title: Text("Workout Program"),
        backgroundColor: Constant.primary, // appbar color.
      foregroundColor: Colors.white,
      ),
      body:  FutureBuilder(
        future: Constant.buildText(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return Loading();
          } else {
            return RefreshIndicator(
              onRefresh: _pullRefresh,
              child: SingleChildScrollView(
                    child: Padding(
                     padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 14),
                      child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
              SizedBox(
                height: 5,
              ),
               
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                child: Text(
                  "Workout Activities",
                  style: Constant.buildTitle(25),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              //category Search
                //       Container(
                //   height: 30,
                //   child: ListView.builder(
                //     physics: const BouncingScrollPhysics(),
                //     scrollDirection: Axis.horizontal,
                //     itemCount: category.length,
                //     itemBuilder: (context, index) => GestureDetector(
                //       onTap: () {
                //         setState(() {
                //           // selectedIndex = index;
                //           // if (category[selectedIndex] == "Trending now") {
                //           //   TrendingNow();
                //           // }
                //         });
                //       },
                //       child: Container(
                //         alignment: Alignment.center,
                //         margin: const EdgeInsets.only(left: 10),
                //         padding: const EdgeInsets.symmetric(horizontal: 20),
                //         decoration: BoxDecoration(
                //           color: index == 1
                //               ? Constant.primary
                //               : Colors.transparent,
                //           borderRadius: BorderRadius.circular(5),
                //           border: Border.all(
                //             color: Colors.white30,
                //             width: 1.0,
                //           ),
                //         ),
                //         child: Text(
                //           category[index],
                //           style: const TextStyle(color: Colors.white),
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
                //     SizedBox(
                //   height: 15,
                // ),
                       WorkoutProgram("Chest",
                  "https://images.unsplash.com/photo-1584466977773-e625c37cdd50?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=387&q=80",1),
              SizedBox(height: 20,),
              WorkoutProgram("Back",
                  "https://images.unsplash.com/photo-1605296867424-35fc25c9212a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80",2),
              SizedBox(height: 20,),
              WorkoutProgram("Shoulder",
                  "https://cdn.muscleandstrength.com/sites/default/files/field/feature-wide-image/workout/3-week-shoulder-workout-wide.jpg",3),
              SizedBox(height: 20,),
              WorkoutProgram("Bicep",
                  "https://images.unsplash.com/photo-1581009146145-b5ef050c2e1e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80",4),
              SizedBox(height: 20,),
              WorkoutProgram("Tricep",
                  "https://images.unsplash.com/photo-1507398941214-572c25f4b1dc?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=773&q=80",4),
              SizedBox(height: 20,),
              WorkoutProgram("Abs",
                  "https://images.unsplash.com/photo-1577221084712-45b0445d2b00?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=398&q=80",6),
              SizedBox(
                height: 20,
              ),
              WorkoutProgram("Leg",
                  "https://images.unsplash.com/photo-1574680178050-55c6a6a96e0a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=869&q=80",5),
                      ],
              ),
                    ),
                  ),
            );
          }
        },
      ),
    );
  }

  Future<void> _pullRefresh() async {
    List<String> freshNumbers = await NumberGenerator().slowNumbers();
    setState(() {
      futureNumbersList = Future.value(freshNumbers);
    });
  }

  Widget WorkoutProgram(String wname, String wimage,int workoutType) {
    var mSize = MediaQuery.of(context).size;
    return InkWell(
      onTap: (){
        Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                 WorkoutDetail(trainingCat:workoutType)));
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: Stack(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Constant.imageLoadingNetworkForProgram(wimage, mSize.width)),
            Positioned.fill(
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("${wname} Workout", style: TextStyle(color: Colors.white,fontSize: 16)),
                      Icon(
                        Icons.play_circle_fill_rounded,
                        size: 35,
                        color: Colors.white,
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NumberGenerator {
  Future<List<String>> slowNumbers() async {
    return Future.delayed(
      const Duration(milliseconds: 1000),
      () => numbers,
    );
  }

  List<String> get numbers => List.generate(5, (index) => number);

  String get number => Random().nextInt(99999).toString();
}
