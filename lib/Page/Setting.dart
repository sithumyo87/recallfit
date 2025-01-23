import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/Page/Get_started.dart';
import 'package:workout/Settings/Account_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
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
      body:  Column(
        children: [
          Container(
            width: mSize.width,
            height: 100,
            decoration: new BoxDecoration(
              // borderRadius: new BorderRadius.circular(16.0),
              color: Constant.primary,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
              child: Align(alignment: Alignment.bottomLeft,child: Text("Settings",style: TextStyle(color: Colors.white,fontSize: 24),)),
            ),
          ),
          
          Expanded(
            child: Container(
                margin: EdgeInsets.symmetric(vertical: 15,horizontal: 10),
                child: ListView(
                   children: ListTile.divideTiles(
                    context: context,
                    tiles: [
                      Text('General'.toUpperCase(),style: TextStyle(color: Colors.blueGrey,fontSize: 13,fontWeight: FontWeight.bold),),
                      getListViewContent(
                        Icons.person,"Profile", link: "/profile"
                      ),
                      Container(height: 0.6, color: Colors.white30),
                      getListViewContent(Icons.person, "Account",
                      link: "/account_setting"),
                      Container(height: 0.6, color: Colors.white30),
                      getListViewContent(Icons.contact_page, "Contact",link: "/contact"),
                      Container(height: 0.6, color: Colors.white30),
                  getListViewContent(Icons.logout, "Log Out"),
                  Container(height: 0.6, color: Colors.white30),
                  SizedBox(height: 30,),
                   Text(
                    'Feedback'.toUpperCase(),
                    style: TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 13,
                        fontWeight: FontWeight.bold),
                  ),
                  getListViewContent(Icons.report_problem, "Report a bug"),
                  Container(height: 0.6, color: Colors.white30),
                  getListViewContent(Icons.send, "Send Feedback"),
                  Container(height: 0.6, color: Colors.white30),
          
                    ]).toList(),
                ),
              ),
          ),
        ],
      ),
    );
  }

void signUserOut() {
    _exitApp(context);
  }

  Future<dynamic> _exitApp(BuildContext context) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Do you want to Log Out?'),
          // content: Text('We hate to see you leave...'),
          actions: <Widget>[
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                primary: Colors.white,
                onPrimary: Colors.black,
              ),
              onPressed: () {
                print("you choose no");
                Navigator.of(context).pop(false);
              },
              child: Text(
                'No',
              ),
            ),
            ElevatedButton(
              onPressed: () async{
                // FirebaseAuth.instance.signOut();
                SharedPreferences preferences = await SharedPreferences.getInstance();
            await preferences.clear();
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => GetStarted()));
              },
              child: Text('Yes'),
            ),
          ],
        );
      },
    );
  }

Widget getListViewContent(licon,lname, {link="/setting"}){
 return  ListTile(
  onTap: () {
    print(lname);
        lname == "Log Out" ? signUserOut() : Navigator.pushNamed(context, link);
       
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