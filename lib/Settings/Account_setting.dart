import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';

class AccountSetting extends StatefulWidget {
  const AccountSetting({super.key});

  @override
  State<AccountSetting> createState() => _AccountSettingState();
}

class _AccountSettingState extends State<AccountSetting> {
  
  

  @override
  Widget build(BuildContext context) {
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
                    "Account Settings",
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
                    'Personal Details'.toUpperCase(),
                    style: TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 13,
                        fontWeight: FontWeight.bold),
                  ),
                  getListViewContent(Icons.person, "Username Change",llink: "/username_change"),
                  getListViewContent(Icons.accessibility_sharp, "Body Data Change",
                      llink: "/body_change"),
                  Container(height: 0.6, color: Colors.white30),
                  getListViewContent(Icons.lock, "Password Change",
                      llink: "/password_change"),
                  Container(height: 0.6, color: Colors.white30),
                ]).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

Widget getListViewContent(licon,lname, {llink}){
 return ListTile(
  onTap: (){
    Navigator.pushNamed(context, llink);
  },
            dense: true,
            minLeadingWidth: 10.0,
            leading: Icon(
              licon,
              size: 15.0,
              color: Constant.primary,
            ),
            title: Text(
              lname,
              style: TextStyle(fontSize: 13,color: Constant.primary),
              textAlign: TextAlign.left,
            ),
            trailing: Icon(Icons.chevron_right_sharp,color: Constant.primary,),
          );
}
}