import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/util/Loading.dart';

class WorkoutProgram extends StatefulWidget {
  const WorkoutProgram({super.key});

  @override
  State<WorkoutProgram> createState() => _WorkoutProgramState();
}

class _WorkoutProgramState extends State<WorkoutProgram> {

  List category = ['S&C','Circuit training','Crossfit','Barre','Aerial','Boxing'];

  @override
  Widget build(BuildContext context) {
    
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      bottomNavigationBar: BottomNav(selectedIndex: 2),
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
            return SingleChildScrollView(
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
          // Container(
          //       height: 30,
          //       child: ListView.builder(
          //         physics: const BouncingScrollPhysics(),
          //         scrollDirection: Axis.horizontal,
          //         itemCount: category.length,
          //         itemBuilder: (context, index) => GestureDetector(
          //           onTap: () {
          //             setState(() {
          //               // selectedIndex = index;
          //               // if (category[selectedIndex] == "Trending now") {
          //               //   TrendingNow();
          //               // }
          //             });
          //           },
          //           child: Container(
          //             alignment: Alignment.center,
          //             margin: const EdgeInsets.only(left: 10),
          //             padding: const EdgeInsets.symmetric(horizontal: 20),
          //             decoration: BoxDecoration(
          //               color: index == 1
          //                   ? Constant.primary
          //                   : Colors.transparent,
          //               borderRadius: BorderRadius.circular(5),
          //               border: Border.all(
          //                 color: Colors.white30,
          //                 width: 1.0,
          //               ),
          //             ),
          //             child: Text(
          //               category[index],
          //               style: const TextStyle(color: Colors.white),
          //             ),
          //           ),
          //         ),
          //       ),
          //     ),
        SizedBox(
                height: 15,
              ),
           WorkoutProgram("Circuit Training",
                "https://blog.nasm.org/hubfs/circuit-training.jpg"),
            SizedBox(height: 20,),
            WorkoutProgram("Crossfit",
                "https://plus.unsplash.com/premium_photo-1664109999840-3f7e97489e53?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
            SizedBox(height: 20,),
            WorkoutProgram("Barre",
                "https://balancedbody-wp.azurefd.net/app/uploads/2022/04/barre.jpg"),
            SizedBox(height: 20,),
            WorkoutProgram("Aerial",
                "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=1840&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
            SizedBox(height: 20,),
            WorkoutProgram("Boxing",
                "https://images.unsplash.com/photo-1577221084712-45b0445d2b00?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=398&q=80"),
            SizedBox(
              height: 20,
            ),
            WorkoutProgram("Strength & Condition",
                "https://strengthandconditioningeducation.com/wp-content/uploads/2022/02/SC-Client-Pushing-weighted-sledge.jpg"),
          ],
            ),
        ),
      );
          }
        },
      ),
    );
  }

  Widget WorkoutProgram(String wname, String wimage) {
    var mSize = MediaQuery.of(context).size;
    return InkWell(
      onTap: (){
        Navigator.pushNamed(context, '/workout_detail');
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
