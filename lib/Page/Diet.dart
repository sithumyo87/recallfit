
import 'package:clean_calendar/clean_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/util/Loading.dart';

class Diet extends StatefulWidget {
  const Diet({super.key});

  @override
  State<Diet> createState() => _DietState();
}

class _DietState extends State<Diet> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNav(selectedIndex: 3),
      appBar: AppBar(
        elevation: 2,
        title: const Text("Diet Plan"),
      ),
      body:  FutureBuilder(
        future: Constant.buildText(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
             return Loading();
          } else {
            return Column(
        children: [
           Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(
                  height: 100,
                ),
                SizedBox(
                  width: 100,
                  child: InkWell(
                    child: ElevatedButton(
                        child: Text("W.Loss".toUpperCase(),
                            style: TextStyle(fontSize: 14)),
                        style: ButtonStyle(
                            foregroundColor:
                                MaterialStateProperty.all<Color>(Colors.white),
                            backgroundColor: MaterialStateProperty.all<Color>(
                                Constant.primary),
                            shape: MaterialStateProperty.all<
                                    RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                    // borderRadius: BorderRadius.circular(18.0),
                                    side:
                                        BorderSide(color: Constant.primary)))),
                        onPressed: () =>
                            Navigator.pushNamed(context, '/diet')),
                  ),
                ),
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                      child: Text("W.Gain".toUpperCase(),
                          style: TextStyle(fontSize: 14)),
                      style: ButtonStyle(
                          foregroundColor:
                              MaterialStateProperty.all<Color>(Colors.white),
                          backgroundColor: MaterialStateProperty.all<Color>(
                              Colors.transparent),
                          shape: MaterialStateProperty.all<
                                  RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                  // borderRadius: BorderRadius.circular(18.0),
                                  side: BorderSide(color: Constant.primary)))),
                      onPressed: () => Navigator.pushNamed(context, '/diet')),
                )
              ],
            ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  crossAxisSpacing: 5.0,
                  mainAxisSpacing: 5.0,
                ),
                itemCount: 30,
                itemBuilder: (context, index) {
                  return getNumberCalender(index+1);
                
                },
              ),
          ),
        ],
      );
          }
        },
      ),
      
        
    );
  }

Widget getNumberCalender($i){
  
  return InkWell(
    onTap: (){
      Navigator.pushNamed(context, '/diet_detail',
            arguments: {'id': $i});
    },
    child: Container(
        
          decoration: BoxDecoration(
            color: Colors.green,
            border: Border.all(
              color: Constant.primary,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 20),
            child: Text(
               $i.toString(),
              style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
        ),
  );
}
}

