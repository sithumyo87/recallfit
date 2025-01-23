import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:workout/Constant.dart';
import 'package:workout/api/apilink.dart';
import 'package:workout/util/Loading.dart';
import 'package:http/http.dart' as http;

class DietDetail extends StatefulWidget {
  final String? type;
  final int? day;
  const DietDetail({super.key, required this.type, required this.day});

  @override
  State<DietDetail> createState() => _DietDetailState();
}

class _DietDetailState extends State<DietDetail> {
  bool isLoading = true;
  var diet;

  void initState() {
    super.initState();
    // print(type);
    getFormData();
    print("Data is On");
  }

  void getFormData() async {
    try {
      var url = Uri.parse(
          '${apiPath}/diet/${widget.type}/${widget.day}');
      print('get list url $url');
      http.Response response = await http.get(url);
      print('repsone $response');
      var data = jsonDecode(response.body);
      print(data);

      if (data['status'] == true) {
        setState(() {
          diet = data['diet'];
          print(diet);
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
    } catch (e) {
      stopLoading();
      print('exception $e');
      // showAlertDialog( data['title'], data['message'],context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Diet Plan Detail'),
      ),
      body: FutureBuilder(
        future: Constant.buildText(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return Loading();
          } else {
            return Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      colorFilter: new ColorFilter.mode(
                          Colors.black.withOpacity(0.2), BlendMode.dstATop),
                      image: AssetImage("assets/image/body.png"),
                      fit: BoxFit.cover)),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        "Day ${widget.day}",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Constant.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Html(data: """ ${diet?['meal_plan']} """, style: {
                      "body": Style(color: Colors.white),
                       "h3": Style(color: Constant.primary)
                    }),
                    Center(
                      child: Container(
                        width: 100,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 20.0),
                          child: ElevatedButton(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Icon(Icons.check),
                                Text(
                                  'Done',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 15),
                                ),
                              ],
                            ),
                            onPressed: () {
                              print('Successfully log in ');
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
        },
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
