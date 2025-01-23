import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:video_player/video_player.dart';
import 'package:workout/Constant.dart';
import 'package:workout/Page/Bottom_nav.dart';
import 'package:workout/Page/Category_card.dart';
import 'package:workout/Page/Get_started.dart';
import 'package:workout/model/user_model.dart';
import 'package:workout/net/firebase.dart';
import 'package:workout/util/Loading.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final FirebaseAuth auth = FirebaseAuth.instance;
  bool isLoading = true;
  String? accountType;
  String? accountTime;
  String? accountName;
  // final SharedPreferences preferences;

  @override
  void initState() {
    // accountUpdate();\
    getUserData();
    // getAccountDetail();
    print(DateTime.now());
    // loadData();
    super.initState();
  }

  void getUserData() async{
    setState((){
      isLoading = true;
    });

   final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      isLoading = false;
      accountName = prefs.getString("name").toString();
      // print("this is accou")
    });
  }
  void signUserOut() {
    _exitApp(context);
  }


  void getAccountDetail() async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    final User? user = auth.currentUser;
    String uid = auth.currentUser!.uid.toString();
     isLoading = true;
    final userdata2 = await FirebaseFirestore.instance
        .collection('Users')
        .where('uid', isEqualTo: uid)
        .get()
        .then((snapShot) =>
            snapShot.docs.map((e) => e.data()['displayName']).toString());
    final userdata3 = await FirebaseFirestore.instance
        .collection('Users')
        .where('uid', isEqualTo: uid)
        .get()
        .then((snapShot) =>
            snapShot.docs.map((e) => e.data()['type']).toString());
    // print(userdata2);
    setState(() {
      accountName = userdata2;
       isLoading = false;
       if (accountName != "") {
       accountName = userdata2.substring(1, userdata2.length - 1);
       }
      accountType = userdata3;
      print(accountName);
    });
  }

  Future<void> accountUpdate() async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    final User? user = auth.currentUser;
    //  isLoading = true;
    print(user!.displayName ?? "Hi");
    final uid = user!.uid;
    DateTime now = DateTime.now();
    print(now);
    final userdata = await FirebaseFirestore.instance
        .collection('Users')
        .where('uid', isEqualTo: uid)
        .get()
        .then((snapShot) => snapShot.docs.map((e) => e.data()['access_time'].toString()));
        
    setState(() {
       accountTime = userdata.toString();
        isLoading = false;
       print('This is accountTIm ${userdata}');
    });
    if (accountTime != "" ) {
      String ts = accountTime!.substring(1, accountTime!.length - 1);
      print('THIs is ${ts}');
      if(ts != "" ){
        Timestamp stamp = customTimeStamp(ts);
        DateTime date = stamp.toDate();
        print("${date} this is date");
        if (date.isBefore(now)) {
          QuerySnapshot querySnap = await FirebaseFirestore.instance
              .collection('Users')
              .where('uid', isEqualTo: user.uid)
              .get();
          print("RHis is ${querySnap}");
          QueryDocumentSnapshot doc = querySnap.docs[0];
          print(
              doc); // Assumption: the query returns only one document, THE doc you are looking for.
          DocumentReference docRef = doc.reference;
          print('${docRef} this si docROf');
          await docRef.update({
            "type": "free",
          });
        }
      }
      
      }
      
   
  }

  

  // loadData() {
  //   //somecode to load data
  //   if (mounted) {
  //     setState(() {
  //       isLoading = false; //setting state to false after data loaded
  //       print("Hello I am loaded");
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      bottomNavigationBar: BottomNav(selectedIndex: 0),
      body: isLoading ? Center(child: CircularProgressIndicator()) : Padding(
              padding: const EdgeInsets.only(top: 40, left: 20, right: 20),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/image/profile.png',
                                width: 30,
                                height: 30,
                                color: Constant.primary,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Welcome Back",
                                      style: TextStyle(
                                          fontSize: 20,
                                          color: Constant.primary),
                                    ),
                                    Row(
                                      children: [
                                        // if (auth.currentUser != null) ...[
                                        //   if (auth.currentUser!.displayName ==
                                        //           "" ||
                                        //       auth.currentUser!.displayName ==
                                        //           null) ...[
                                        //     if (accountName != "" ||
                                        //         accountName != null) ...[
                                        //       Text(
                                        //         accountName.toString(),
                                        //         style: TextStyle(
                                        //             fontWeight: FontWeight.bold,
                                        //             fontSize: 18,
                                        //             color: Colors.white),
                                        //       )
                                        //     ] else ...[
                                        //       Text(
                                        //         "Users",
                                        //         style: TextStyle(
                                        //             fontWeight: FontWeight.bold,
                                        //             fontSize: 18,
                                        //             color: Colors.white),
                                        //       )
                                        //     ]
                                        //   ] else ...[
                                        //     Text(
                                        //       auth.currentUser!.displayName
                                        //           .toString(),
                                        //       style: TextStyle(
                                        //           fontWeight: FontWeight.bold,
                                        //           fontSize: 18,
                                        //           color: Colors.white),
                                        //     )
                                        //   ]
                                        // ] else ...[
                                        //   Text("User"),
                                        // ],
                                        Text(accountName ?? "Test",style: TextStyle(color: Colors.white),),
                                        Text(
                                            accountType == "()" ||
                                                    accountType == "" ||
                                                    accountType == null
                                                ? "(Free)"
                                                : accountType.toString(),
                                            style: TextStyle(
                                                fontSize: 14,
                                                color: Constant.primary)),
                                      ],
                                    ),
                                    // Text('${auth.currentUser!.email}' ??  "HEllo Email",style: TextStyle(color: Colors.white,fontSize: 10),),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          InkWell(
                              onTap: () {
                                Navigator.pushNamed(context, '/setting');
                                print("Hello");
                              },
                              child: Container(
                                width: 50,
                                height: 50,
                                child: Icon(
                                  Icons.settings,
                                  color: Constant.primary,
                                  size: 25,
                                ),
                              )),
                          // GestureDetector(
                          // onTap: () {
                          //   signUserOut();
                          //   print("Hello");
                          // },
                          // child: Container(
                          //   width: 50,
                          //   height: 50,
                          //   child: Icon(
                          //     Icons.logout,
                          //     color: Constant.primary,
                          //     size: 25,
                          //   ),
                          // ))
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Text(
                      "Today Workout Trend".toUpperCase(),
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Constant.primary),
                    ),
                    // SizedBox(
                    //   height: 10,
                    // ),
                    Stack(
                      children: [
                        ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Constant.imageLoadingNetwork(
                                'https://images.pexels.com/photos/13849267/pexels-photo-13849267.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2')),
                        Positioned.fill(
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 25, horizontal: 20),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(30.0)),
                                    primary: Constant.primary),
                                child: Text(
                                  'View Program ',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 12),
                                ),
                                onPressed: () {
                                  print('Successfully log in ');
                                  Navigator.pushNamed(context, '/workout');
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Workout Activities".toUpperCase(),
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Constant.primary),
                        ),
                        InkWell(
                          onTap: () => Navigator.pushNamed(context, '/workout'),
                          child: Text(
                            'Click here',
                            style: TextStyle(
                                decoration: TextDecoration.underline,
                                color: Constant.primary,
                                fontSize: 12),
                          ),
                        )
                      ],
                    ),
                    Expanded(
                        child: GridView.count(
                      crossAxisCount: 2,
                      childAspectRatio: 1,
                      crossAxisSpacing: 0,
                      mainAxisSpacing: 20,
                      children: [
                        CategoryCard(
                          svgSrc: "assets/image/gym.svg",
                          title: "Workout",
                          press: '/workout',
                        ),
                        CategoryCard(
                            svgSrc: "assets/image/Hamburger.svg",
                            title: "Diet",
                            press: '/dietForCutting'),
                        //  CategoryCard(svgSrc: "assets/image/.svg",title: "Meditation",press: (){}),

                        CategoryCard(
                            svgSrc: "assets/image/yoga.svg",
                            title: "Program",
                            press: '/program'),
                      ],
                    )),
                  ])),
    );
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
              onPressed: () {
                FirebaseAuth.instance.signOut();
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

  Timestamp customTimeStamp(String strSeconds) {
      final seconds = strSeconds.substring(
          strSeconds.indexOf('=') + 1, strSeconds.indexOf(','));
      final nanoSeconds = strSeconds.substring(
          strSeconds.lastIndexOf('=') + 1, strSeconds.indexOf(')'));
      final lastTime =
          Timestamp(int.tryParse(seconds) ?? 0, int.tryParse(nanoSeconds) ?? 0);
      return lastTime;
  }
}
