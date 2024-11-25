import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';

class Contact extends StatefulWidget {
  const Contact({super.key});

  @override
  State<Contact> createState() => _ContactState();
}

class _ContactState extends State<Contact> {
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
                    "Contact",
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
                    'Call Center Details'.toUpperCase(),
                    style: TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 13,
                        fontWeight: FontWeight.bold),
                  ),
                  getListViewContent(Icons.phone, "+959 779 795 112",
                      llink: "tel://+959779795112"),
                  Container(height: 0.6, color: Colors.white30),
                  getListViewContent(Icons.email, "contact@recallfit@gmail.com",
                      llink: "mailto:contact@recallfit@gmail.com"),
                  Container(height: 0.6, color: Colors.white30),
                  ListTile(
                    onTap: () {
                      launchUrl(
                          Uri.parse(("fb-messenger://user/61559572865039")));
                    },
                    dense: true,
                    minLeadingWidth: 10.0,
                    leading: Icon(
                      Icons.facebook,
                      size: 15.0,
                      color: Constant.primary,
                    ),
                    title: Text(
                      "RecallFitness",
                      style: TextStyle(fontSize: 13, color: Constant.primary),
                      textAlign: TextAlign.left,
                    ),
                    trailing: Icon(
                      Icons.chevron_right_sharp,
                      color: Constant.primary,
                    ),
                  ),
                  Container(height: 0.6, color: Colors.white30),
                ]).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget getListViewContent(licon, lname, {llink}) {
    return ListTile(
      onTap: () {
        launchUrlString(llink);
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
        style: TextStyle(fontSize: 13, color: Constant.primary),
        textAlign: TextAlign.left,
      ),
      trailing: Icon(
        Icons.chevron_right_sharp,
        color: Constant.primary,
      ),
    );
  }

  
}
