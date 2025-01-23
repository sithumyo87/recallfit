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

class UsernameChange extends StatefulWidget {
  const UsernameChange({super.key});

  @override
  State<UsernameChange> createState() => _UsernameChangeState();
}

class _UsernameChangeState extends State<UsernameChange> {
    final usernameController = TextEditingController();
    String? userId;
  @override
  void initState() {
    // accountUpdate();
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
      // print("this is accou")
    });
  }

  void accountUpdate() async{
     try {
       print(userId);
      var response = await http.post(
         
          // ignore: unnecessary_brace_in_string_interps
          Uri.parse('${apiPath}/nameUpd/${userId}'),
          body: {
            'name': usernameController.text,
          });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        SharedPreferences prefs = await SharedPreferences.getInstance();
         await prefs.setString("name", data["user"]["name"]);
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
                    "Username Settings",
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  )),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              child: ListView(
                children: ListTile.divideTiles(context: context, tiles: [
                  Text(
                    'Username Change'.toUpperCase(),
                    style: TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 13,
                        fontWeight: FontWeight.bold),
                  ),
                  formWiget("New Username", usernameController),
                  actionButton(context),
                ]).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

 Widget formWiget(String name, TextEditingController textController,
      [hintTxt]) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: TextFormField(
        
        controller: usernameController,
        decoration: InputDecoration(
             prefixIcon: Icon(Icons.email,
              color: Constant.primary,
            ),
            border: OutlineInputBorder(),
            enabledBorder: const OutlineInputBorder(
              borderSide:
                  const BorderSide(color: Constant.primary, width: 0.0),
            ),
            labelText: 'New Username',
            labelStyle: TextStyle(color: Constant.primary),
            hintText: 'Enter New Username'),
             style: TextStyle(fontSize: 14,color: Colors.white),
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
                            Navigator.pop(context);
                          },
                          child: Text("Done"),
                        )
                      ],
                    );
                    
                  });
                  setState(() {
                //<-- Clear at the end
                usernameController.clear();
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
