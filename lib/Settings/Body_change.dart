import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/api/apilink.dart';
import 'package:workout/util/Loading.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:workout/Page/Profile.dart';

class BodyChange extends StatefulWidget {
  const BodyChange({super.key});

  @override
  State<BodyChange> createState() => _BodyChangeState();
}

class _BodyChangeState extends State<BodyChange> {
  final ageController = TextEditingController();
  final weightController = TextEditingController();
  final heightController = TextEditingController();
  final genderController = TextEditingController();
  String? userId;
  late int _selectedYear;
  late int _selectedMonth;
  late int _selectedDate;
  int _groupValue = 0;
  @override
  void initState() {
    // accountUpdate();
    _selectedYear = DateTime.now().year;
    getUserData();
    super.initState();
  }
  // Future<void> accountUpdate() async {
  //   CollectionReference users = FirebaseFirestore.instance.collection('Users');
  //   FirebaseAuth auth = FirebaseAuth.instance;
  //   String uid = auth.currentUser!.uid.toString();
  // auth.currentUser!.updateDisplayName( usernameController.text);
  // }

  void getUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = prefs.getInt("id").toString();
      print("this is userId${userId}");
      // print("this is accou")
    });
  }

  void accountUpdate() async {
    try {
      // print(userId);
      var response = await http.post(

          // ignore: unnecessary_brace_in_string_interps
          Uri.parse('${apiPath}/bodyGender/${userId}'),
          body: {
            'age': "${_selectedYear}-${_selectedMonth.toString().padLeft(2, '0')}-${_selectedDate}",
            'weight': weightController.text,
            'height':  heightController.text,
            'gender': _groupValue.toString(),
            
          });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        print(data);
        SharedPreferences prefs = await SharedPreferences.getInstance();
        // await prefs.setString("name", data["user"]["name"]);
         await prefs.setString("age", data["user"]["age"]);
        await  prefs.setInt("gender", int.parse(data["user"]["gender"]));
        await prefs.setInt("height", int.parse(data["user"]["height"]));
        await prefs.setInt("weight", int.parse(data["user"]["weight"]));
      } else {
        // Navigator.pop(context);
        showAlertDialog('wrong credentials!', context);
        print('failed');
      }
    } catch (e) {
      Navigator.pop(context);
      print(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController usernameController = TextEditingController();
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      bottomNavigationBar: BottomNav(selectedIndex: 0),
      appBar: AppBar(
        elevation: 0,
        leading: BackButton(color: Colors.white),
        backgroundColor: Constant.primary,
      ),
      body: Column(
        children: [
          Container(
            width: mSize.width,
            height: 100,
            decoration: new BoxDecoration(
              // borderRadius: new BorderRadius.circular(16.0),
              color: Constant.primary,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Settings",
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  )),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              child: ListView(
                children: ListTile.divideTiles(context: context, tiles: [
                  // Text(
                  //   'Weight Change(KG)'.toUpperCase(),
                  //   style: TextStyle(
                  //       color: Colors.blueGrey,
                  //       fontSize: 13,
                  //       fontWeight: FontWeight.bold),
                  // ),
                  formWiget("Weight ", weightController, Icons.monitor_weight_sharp,'Weight(Kg)',
                      'Enter Weight(Kg)'),
                  formWiget("Height ", heightController, Icons.emoji_people, "Height(cm)","Enter Height(cm)"),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 100,
                      child: CupertinoDatePicker(
                        backgroundColor: Colors.blue,
                          mode: CupertinoDatePickerMode.date,
                          initialDateTime: DateTime(_selectedYear),
                          minimumYear: 1900,
                          maximumYear: DateTime.now().year,
                          onDateTimeChanged: (DateTime newDateTime) {
                            setState(() {
                              _selectedYear = newDateTime.year;
                            _selectedMonth = 
                                newDateTime.month;
                              _selectedDate =
                                newDateTime.day;

                              print( _selectedMonth);
                            });
                          },
                        ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          // Text('Gender', style: TextStyle(fontSize: 18,color: Colors.white)),
                          Container(
                            child: Column(
                              children: <Widget>[
                                Row(
                                  children: <Widget>[
                                    Expanded(
                                      flex: 1,
                                      child: RadioListTile(
                                        value: 0,
                                        groupValue: _groupValue,
                                        title: Text("Male",style: TextStyle(color: Colors.white),),
                                        tileColor: Colors.blue,
                                        onChanged: (newValue) => setState(
                                            () => _groupValue = newValue!),
                                        activeColor: Colors.red,
                                        selected: false,
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: RadioListTile(
                                        value: 1,
                                        groupValue: _groupValue,
                                        title: Text("Female",style: TextStyle(color: Colors.white)),
                                        tileColor: Colors.blue,
                                        onChanged: (newValue) => setState(
                                            () => _groupValue = newValue!),
                                        activeColor: Colors.red,
                                        selected: false,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  actionButton(context),
                ]).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget formWiget(String name, TextEditingController textController,icon,
      [labelText,hintTxt]) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: TextFormField(
        keyboardType: TextInputType.number,
        controller: textController,
        decoration: InputDecoration(
            prefixIcon: Icon(
             icon,
              color: Constant.primary,
            ),
            border: OutlineInputBorder(),
            enabledBorder: const OutlineInputBorder(
              borderSide: const BorderSide(color: Constant.primary, width: 0.0),
            ),
            labelText: labelText,
            labelStyle: TextStyle(color: Constant.primary),
            hintText: hintTxt),
        style: TextStyle(fontSize: 14, color: Colors.white),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Pls Add ${name}။";
          }
        },
      ),
    );
  }

  

  Widget actionButton(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
            onPressed: () {
              goToBack();
            },
            style: ElevatedButton.styleFrom(
                primary: Colors.black38,
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7)),
            child: Text("Back", style: TextStyle(fontSize: 15))),
        SizedBox(
          width: 10,
        ),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
                primary: Constant.primary,
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7)),
            onPressed: () {
              accountUpdate();
              // accountUpdateByBackend()
              showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text("Successfully Updated"),
                      // content: Text(content),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                    builder: (context) => Profile()));
                            ;
                          },
                          child: Text("Done"),
                        )
                      ],
                    );
                  });
              setState(() {
                //<-- Clear at the end
                ageController.clear();
                weightController.clear();
                heightController.clear();
                // ge.clear();
              });
            },
            child: Text(
              "Update",
              style: TextStyle(fontSize: 15),
            )),
      ],
    );
  }

  void goToBack() {
    Navigator.of(context).pop();
  }

  void showAlertDialog(String title, BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(title),
            // content: Text(content),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: title != 'Unauthorized' ? Text('CLOSE') : Text('OKAY'),
              )
            ],
          );
        });
  }

  
}
