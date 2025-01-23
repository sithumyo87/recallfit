import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/Page/DietForBulking.dart';
import 'package:workout/Page/DietForCutting.dart';
import 'package:workout/Page/Diet_detail.dart';
import 'package:workout/util/Loading.dart';
import 'package:http/http.dart' as http;

class DietForBulking extends StatefulWidget {
  const DietForBulking({super.key});

  @override
  State<DietForBulking> createState() => _DietForBulkingState();
}

class _DietForBulkingState extends State<DietForBulking> {
  bool isLoading = true;
  var diet;
  // @override
  // void initState() {
  //   super.initState();
  //   getFormData();
  //   print("Data is On");
  // }

  // void getFormData() async {
  //   try {
  //     var url = Uri.parse(
  //         'http://192.168.99.90/WorkoutFit-main/public/api/diet/');
  //     print('get list url $url');
  //     http.Response response = await http.get(url);
  //     print('repsone $response');
  //     var data = jsonDecode(response.body);
  //     print(data);

  //     if (data['status'] == true) {
  //       setState(() {
  //          diet = data['diet'];
  //         print(diet);
  //       });
  //       stopLoading();
  //     } else {
  //       stopLoading();
  //       showAlertDialog(
  //         data['title'],
  //         data['message'],
  //         context,
  //       );
  //     }
  //   } catch (e) {
  //     stopLoading();
  //     print('exception $e');
  //     // showAlertDialog( data['title'], data['message'],context);
  //   }
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNav(selectedIndex: 3),
      appBar: AppBar(
        elevation: 2,
        title: const Text("Diet Plan"),
      ),
      body: SingleChildScrollView(
        child: FutureBuilder(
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
                                      MaterialStateProperty.all<Color>(
                                          Colors.white),
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(
                                          Colors.transparent),
                                  shape: MaterialStateProperty.all<
                                          RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                          // borderRadius: BorderRadius.circular(18.0),
                                          side: BorderSide(
                                              color: Constant.primary)))),
                              onPressed: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => DietForCutting()))),
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        child: ElevatedButton(
                            child: Text("W.Gain".toUpperCase(),
                                style: TextStyle(fontSize: 14)),
                            style: ButtonStyle(
                                foregroundColor: MaterialStateProperty.all<Color>(
                                    Colors.white),
                                backgroundColor: MaterialStateProperty.all<Color>(
                                    Constant.primary),
                                shape: MaterialStateProperty.all<
                                        RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                        // borderRadius: BorderRadius.circular(18.0),
                                        side: BorderSide(
                                            color: Constant.primary)))),
                            onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => DietForBulking()))),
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
                        return getNumberCalender(index + 1);
                      },
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }

  Widget getNumberCalender($i) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => DietDetail(type: 'bulking', day: $i)));
      },
      child: Container(
        decoration: BoxDecoration(
          // color: Colors.green,
          border: Border.all(
            color: Constant.primary,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: Text(
            $i.toString(),
            style: TextStyle(
                fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
            textAlign: TextAlign.center,
          ),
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
