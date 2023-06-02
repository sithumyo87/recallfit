import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';

class Workout extends StatefulWidget {
  const Workout({super.key});

  @override
  State<Workout> createState() => _WorkoutState();
}

class _WorkoutState extends State<Workout> {
  @override
  Widget build(BuildContext context) {
    
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      bottomNavigationBar: BottomNav(selectedIndex: 1),
      appBar: AppBar(
        title: Text("Workout Program"),
        backgroundColor: Constant.primary, // appbar color.
      foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Padding(
         padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 14),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 15),
              child: Text(
                "Find Your Best Workout",
                style: Constant.buildTitle(30),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            WorkoutProgram("Chest",
                "https://images.unsplash.com/photo-1584466977773-e625c37cdd50?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=387&q=80"),
            SizedBox(height: 20,),
            WorkoutProgram("Back",
                "https://images.unsplash.com/photo-1605296867424-35fc25c9212a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80"),
            SizedBox(height: 20,),
            WorkoutProgram("Shoulder",
                "https://cdn.muscleandstrength.com/sites/default/files/field/feature-wide-image/workout/3-week-shoulder-workout-wide.jpg"),
            SizedBox(height: 20,),
            WorkoutProgram("Bicep",
                "https://images.unsplash.com/photo-1581009146145-b5ef050c2e1e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80"),
            SizedBox(height: 20,),
            WorkoutProgram("Tricep",
                "https://images.unsplash.com/photo-1507398941214-572c25f4b1dc?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=773&q=80"),
            SizedBox(height: 20,),
            WorkoutProgram("Abs",
                "https://images.unsplash.com/photo-1577221084712-45b0445d2b00?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=398&q=80"),
            SizedBox(
              height: 20,
            ),
            WorkoutProgram("Leg",
                "https://images.unsplash.com/photo-1574680178050-55c6a6a96e0a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=869&q=80"),
          ],
            ),
        ),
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
                child: Image.network(
                  wimage,
                  fit: BoxFit.cover,
                  width: mSize.width,
                  height: 130,
                )),
            Positioned.fill(
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("${wname} Workout", style: Constant.buildTitle(20)),
                      Icon(
                        Icons.play_circle_fill_rounded,
                        size: 35,
                        color: Constant.primary,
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
