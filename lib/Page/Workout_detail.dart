import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/util/Loading.dart';

class WorkoutDetail extends StatefulWidget {
  const WorkoutDetail({super.key});

  @override
  State<WorkoutDetail> createState() => _WorkoutDetailState();
}

class _WorkoutDetailState extends State<WorkoutDetail> {
  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text("Chest Workout"),
        backgroundColor: Constant.primary, // appbar color.
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body:  FutureBuilder(
        future: Constant.buildText(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return Loading();
          } else {
            return Padding(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(
              width: mSize.width,
              height: 50,
              child: TextField(
                style: TextStyle(fontSize: 14),
                cursorColor: Colors.grey,
                decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(top: 15),
                    fillColor: Color.fromARGB(255, 77, 75, 75),
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                      borderSide: BorderSide.none,
                    ),
                    hintText: 'Search Exercise',
                    hintStyle: TextStyle(
                        color: Color.fromARGB(255, 126, 123, 123),
                        fontSize: 17),
                    prefixIcon: Container(
                      // padding: EdgeInsets.all(15),
                      child: Icon(
                        Icons.search,
                        color: Constant.primary,
                      ),
                      width: 18,
                    )),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Expanded(
              child: Center(
                child: ListView(
                  padding: const EdgeInsets.all(10),
                  children: <Widget>[
                    SizedBox(
                      height: 10,
                    ),
                    songWidget("Flat Push", "assets/image/account.jpg", 1),
                    SizedBox(
                      height: 10,
                    ),
                    songWidget("Incline", "assets/image/account.jpg", 2),
                    SizedBox(
                      height: 10,
                    ),
                    songWidget("Demble", "assets/image/account.jpg", 3),
                    
                  ],
                ),
              ),
            ),
          ],
        ),
      );
          }
        },
      ),
    );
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

  Widget songWidget(String singer, String image, num no1) {
    // Object result  = no1 > 10 ? "0${no1.toString()}" : no1;
    num no = no1 + 1;
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, '/workout_play');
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
                  subtitle: Text("Chest",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white70,
                      )),
                  leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        image,
                        width: 50,
                        height: 50,
                      )),
                  trailing: Icon(
                    Icons.play_circle_filled_sharp,
                    color: Colors.white,
                    size: 30,
                  ))),
        ],
      ),
    );
  }
}
