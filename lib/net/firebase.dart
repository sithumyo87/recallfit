import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:workout/model/user_model.dart';


Future<void> userSetup(String type,String displayName,String accessTime)async{
  CollectionReference users = FirebaseFirestore.instance.collection('Users');
  FirebaseAuth auth = FirebaseAuth.instance;
  String uid = auth.currentUser!.uid.toString();
 final userdata2 = await  FirebaseFirestore.instance.collection('Users')
                       .where('uid', isEqualTo: uid).get();
  print('THis is ${userdata2}');
  print('THis is ${userdata2.runtimeType}');
  // return ref.setData({
  //   'uid': user.uid,
  //   'email': user.email,
  //   'photoURL': user.photoUrl,
  //   'displayName': user.displayName,
  //   'lastSeen': DateTime.now()
  // }, merge: true);
  if(userdata2.docs.isEmpty){
    print("IT is true");
    users.add({
      'type': type,
      'displayName': displayName,
      'access_time': DateTime.now(),
      'uid': uid
    });
  }
  print('user is ${users}');
  return;
}



CollectionReference _collectionRef =
    FirebaseFirestore.instance.collection('Users');

List<String> docIDs = [];
Future<void> getData() async {
final FirebaseAuth auth = FirebaseAuth.instance;
final User? user = auth.currentUser;
  final uid = user!.uid;
  
  // var collection = FirebaseFirestore.instance.collection('collection');
 
  
//  final userdata2 = await  FirebaseFirestore.instance.collection('Users')
//                        .where('uid', isEqualTo: uid).get()
//       .then((snapShot) => snapShot.docs.map((e) => e.data()['access_time']));

     
                       
  //  print(currentUser);
  //get all data
  // CollectionReference users = FirebaseFirestore.instance.collection('Users');
  // final allData = await users.doc("Users/${FirebaseAuth.instance.currentUser!.uid}").get();

  // print("Data collection start");
  
}
// DateTime? accountTime;
Future<void> accountUpdate() async {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final User? user = auth.currentUser;
  final uid = user!.uid;
   DateTime now = DateTime.now();
   print(now);
  final userdata2 = await  FirebaseFirestore.instance.collection('Users')
                       .where('uid', isEqualTo: uid).get()
      .then((snapShot) => snapShot.docs.map((e) => e.data()['access_time']));
    // accountTime = DateTime.parse(userdata2);
  ;
  //     Timestamp stamp = Timestamp.now();
  // DateTime date = userdata2.toDate();
  print(userdata2 );
  print(userdata2.runtimeType);
  //  print(now.isBefore(accountTime));
  // if(now > userdata2){

  // }
  QuerySnapshot querySnap = await FirebaseFirestore.instance
      .collection('Users')
      .where('uid', isEqualTo: user.uid)
      .get();
  print(querySnap);
  QueryDocumentSnapshot doc = querySnap.docs[
      0]; 
      print(doc);// Assumption: the query returns only one document, THE doc you are looking for.
  DocumentReference docRef = doc.reference;
  await docRef.update({
    "type": "premium",
  });
}
