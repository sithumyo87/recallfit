import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';

class UsernameChange extends StatefulWidget {
  const UsernameChange({super.key});

  @override
  State<UsernameChange> createState() => _UsernameChangeState();
}

class _UsernameChangeState extends State<UsernameChange> {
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
             style: TextStyle(fontSize: 14),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "${name}ကို ထည့်ပါ။";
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
              // startLoading();
              // saveFile(context);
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
}
