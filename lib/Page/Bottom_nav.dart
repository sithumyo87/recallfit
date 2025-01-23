import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:url_launcher/url_launcher.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key, required this.selectedIndex});
  final int selectedIndex;

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  @override
  void initState() {
    // getAccountType();
    super.initState();
  }

  String? accountType;
  void getAccountType() async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    final User? user = auth.currentUser;
    String uid = auth.currentUser!.uid.toString();

    final userdata2 = await FirebaseFirestore.instance
        .collection('Users')
        .where('uid', isEqualTo: uid)
        .get()
        .then((snapShot) =>
            snapShot.docs.map((e) => e.data()['type']).toString());
    // print(userdata2);
    setState(() {
      accountType = userdata2;
      print(accountType);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: GNav(
            backgroundColor: Colors.black,
            color: Colors.white,
            activeColor: Colors.white,
            tabBackgroundColor: Colors.grey.shade800,
            selectedIndex: widget.selectedIndex,
            onTabChange: (index) {
              switch (index) {
                case 0:
                  Navigator.pushNamed(context, '/home');
                  break;
                case 1:
                  Navigator.pushNamed(context, '/workout');
                  break;
                case 2:
                Navigator.pushNamed(context, '/program');
                // if (accountType == "(premium)") {
                //      Navigator.pushNamed(context, '/program');
                //   } else {
                //     showPremium();
                //   }
                 
                  break;
                case 3:
                 Navigator.pushNamed(context, '/dietForCutting');
                  // showPremium();
                  // print(accountType);
                  // if (accountType == "(premium)") {
                  //   Navigator.pushNamed(context, '/dietForCutting');
                  // } else {
                  //   showPremium();
                  // }

                  break;
                // case 4:
                //   Navigator.pushNamed(context, '/profile');
                //   break;
              }
            },
            gap: 8, // the tab button gap between icon and text
            iconSize: 24, // tab button icon size
            padding: EdgeInsets.all(16), // navigation bar padding
            tabs: [
              GButton(
                icon: Icons.home,
                text: 'Home',
              ),
              GButton(
                icon: Icons.sports_gymnastics,
                text: 'Activities',
              ),
              GButton(
                icon: Icons.fitness_center,
                text: 'Program',
              ),
              GButton(
                icon: Icons.food_bank,
                text: 'Diet Plan',
              ),
              // GButton(
              //   icon: Icons.person,
              //   text: 'Profile',
              // )
            ]),
      ),
    );
  }

  Future<void> showPremium() {
    return showModalBottomSheet<void>(
      backgroundColor: Colors.white, // bottomsheet color
      barrierColor: Colors.black54,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.0))),
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 300,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.workspace_premium),
                    const Text(
                      'RecallFit Premium',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("RecallFit Premium".toUpperCase()),
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: InkWell(
                                onTap: ()async{
                                  final backButton =
                            await Navigator.of(context).push<bool?>(
                          PageRouteBuilder(
                            opaque: false,
                            barrierDismissible: true,
                            pageBuilder: (_, __, ___) => const Page2(),
                          ),
                        );

                        if (backButton == null || backButton == false) {
                          if (mounted) Navigator.of(context).pop();
                        }
                                  const Text("tap to navigate to 2nd page");
                                },
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("Premium Month"),
                                        Text("Unlimited Access to one month"),
                                      ],
                                    ),
                                    Text("\$9.99")
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 2,
                          ),
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: InkWell(
                                onTap: () async {
                                  final backButton =
                                      await Navigator.of(context).push<bool?>(
                                    PageRouteBuilder(
                                      opaque: false,
                                      barrierDismissible: true,
                                      pageBuilder: (_, __, ___) =>
                                          const Page2(),
                                    ),
                                  );

                                  if (backButton == null ||
                                      backButton == false) {
                                    if (mounted) Navigator.of(context).pop();
                                  }
                                  const Text("tap to navigate to 2nd page");
                                },
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("Premium Month"),
                                        Text("Unlimited Access to one Year"),
                                      ],
                                    ),
                                    Text("\$99.99")
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // ElevatedButton(
                //   child: const Text('Close BottomSheet'),
                //   onPressed: () {
                //     Navigator.pop(context);
                //    },
                //  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class Page2 extends StatelessWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:   Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(60), topLeft: Radius.circular(60)),
        ),
        height: 300,
        width: double.maxFinite,
        child:  Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.workspace_premium),
                 Text(
                  'RecallFit Premium',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("RecallFit Premium Payment".toUpperCase()),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: InkWell(
                            onTap: () async {
                            launchUrl(Uri.parse(
                                    ("fb-messenger://user/61559572865039")));
                            },
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Digital Payment"),
                                      Text("KBZ,Wave,Mobile Banking"),
                                    ],
                                  ),
                                  // Text("\$9.99")
                                  Icon(Icons.workspace_premium)
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 2,
                      ),
                      
                    ],
                  ),
                ),
              ),
            ),
            // ElevatedButton(
            //   child: const Text('Close BottomSheet'),
            //   onPressed: () {
            //     Navigator.pop(context);
            //    },
            //  ),
          ],
        ),
      ),
    ),
    );
  }
}

launchMessenger() async{
 String facebookIdHere="61559572865039";
 String url() {
  if (Platform.isAndroid) {
    String uri = 'fb-messenger://user/$facebookIdHere';
    return uri;
  } else if (Platform.isIOS) {
    // iOS
    String uri = 'https://m.me/$facebookIdHere';
    return uri;
  }
  else{
    return 'error';
  }
}

if (await canLaunchUrl(Uri.parse(url()))) {
  await launchUrl(Uri.parse(url()));
} else {
  throw 'Could not launch ${url()}';
}}
