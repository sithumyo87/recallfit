import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter/material.dart';
import 'package:workout/Constant.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workout/Page/Home.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
   bool isLoading = true;
  String? accountType;
  String? accountEmail;
  String? accountName;
   String? accountAge;
    String?  accountGender;
      String? accountHeight;
      String? accountWeight;

  @override
  void initState() {
    // accountUpdate();\
    getUserData();
    // getAccountDetail();
    print(DateTime.now());
    // loadData();
    super.initState();
  }

  void getUserData() async {
    setState(() {
      isLoading = true;
    });

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      isLoading = false;
      accountName = prefs.getString("name").toString();
      accountEmail = prefs.getString("email").toString();
      accountAge = prefs.getString("age").toString();
      accountGender = prefs.getInt("gender").toString();
      accountHeight = prefs.getInt("height").toString();
      accountWeight = prefs.getInt("weight").toString();
      accountType = prefs.getInt("type").toString();
      // print("this is accou")
    });
  }
  @override
    Widget build(BuildContext context) {
      var mSize = MediaQuery.of(context).size;
      return Scaffold(
        appBar: AppBar(
          title: Text("Profile"),
           actions: [
          IconButton(
            icon: const Icon(Icons.home),
            tooltip: 'Home',
            onPressed: () {
              Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => Home()));
            },
          ),
        ],
          backgroundColor: Constant.primary, // appbar color.
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 20,
              ),
              Text(
                "Username",
                style: Constant.buildTitle(25),
              ),
              Text(
                 accountName == "null" ? "-" : accountName.toString(),
                style: Constant.buildTitle(20),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Email",
                style: Constant.buildTitle(25),
              ),
              Text(
                 accountEmail == "null" ? "-" : accountEmail.toString(),
                style: Constant.buildTitle(20),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Gender",
                style: Constant.buildTitle(25),
              ),
              Text(
               accountGender == "null"  ? "-" :(accountGender.toString() == "0" ? "Male" : "Female")  ,
                style: Constant.buildTitle(20),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Age",
                style: Constant.buildTitle(25),
              ),
              Text(
                 accountAge == "null" ? "-" : accountAge.toString(),
                style: Constant.buildTitle(20),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Weight",
                style: Constant.buildTitle(25),
              ),
              Text(
                accountAge == "null" ? "-" : accountWeight.toString()  + "lb" ,
                style: Constant.buildTitle(20),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Height",
                style: Constant.buildTitle(25),
              ),
              Text(
                accountHeight == "null" ? "-" : accountHeight.toString()  + "cm",
                style: Constant.buildTitle(20),
              ),
              SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      );
    }
}
