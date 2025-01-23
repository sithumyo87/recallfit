import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:workout/Constant.dart';

class CategoryCard extends StatefulWidget {
  final String svgSrc;
  final String title;
  final String press;

  const CategoryCard(
      {Key? key,
      required this.svgSrc,
      required this.title,
      required this.press})
      : super(key: key);

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  @override
  void initState() {
    getAccountType();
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
    return  ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Container(
                    // padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 33, 42, 49),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                      BoxShadow(
                        offset: Offset(0,17),
                        blurRadius: 17,
                        spreadRadius: -23,
                        color: Colors.black
                      )
                    ]
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          
                          if (accountType == "(premium)") {
                  Navigator.pushNamed(context, '${widget.press}');
                } else {
                  if (widget.press == "/program" ||
                      widget.press == "/dietForCutting") {
                    showPremium();
                  }else{
                    Navigator.pushNamed(context, '${widget.press}');
                  }
                  
                }
                          
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(children: [
                            Spacer(),
                            SvgPicture.asset(widget.svgSrc),
                            Spacer(),
                            Text(widget.title,textAlign: TextAlign.center,style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 15,color: Constant.primary),),
                //             Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Text("Workout", style: Constant.buildTitle(20)),
                //     Icon(
                //       Icons.play_circle_fill,
                //       size: 35,
                //       color: Constant.primary,
                //     )
                //   ],
                // ),
                          ]),
                        ),
                      ),
                    ),
                    
                  ),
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
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Premium Year"),
                                      Text("Unlimited Access to one year"),
                                    ],
                                  ),
                                  Text("\$99.99")
                                ],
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
      body: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(60), topLeft: Radius.circular(60)),
          ),
          height: 300,
          width: double.maxFinite,
          child: Column(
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
                    padding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("RecallFit Premium Payment".toUpperCase()),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: InkWell(
                              onTap: () async {
                                launchMessenger();
                              },
                              child: Center(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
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

launchMessenger() async {
  String facebookIdHere = "100100448516094";
  String url() {
    if (Platform.isAndroid) {
      String uri = 'fb-messenger://user/$facebookIdHere';
      return uri;
    } else if (Platform.isIOS) {
      // iOS
      String uri = 'https://m.me/$facebookIdHere';
      return uri;
    } else {
      return 'error';
    }
  }

  if (await canLaunchUrl(Uri.parse(url()))) {
    await launchUrl(Uri.parse(url()));
  } else {
    throw 'Could not launch ${url()}';
  }
}
