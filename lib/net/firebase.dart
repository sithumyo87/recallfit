import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:workout/model/user_model.dart';


Future<void> userSetup(String type,String displayName,String accessTime)async{
  CollectionReference users = FirebaseFirestore.instance.collection('Users');
  FirebaseAuth auth = FirebaseAuth.instance;
  String uid = auth.currentUser!.uid.toString();
  users.add({
    'type' : type,
    'displayName': displayName,
    'access_time' : "",
    'uid':uid
  });
  return;
}



CollectionReference _collectionRef =
    FirebaseFirestore.instance.collection('Users');

List<String> docIDs = [];
Future<void> getData() async {
final FirebaseAuth auth = FirebaseAuth.instance;
final User? user = auth.currentUser;
  final uid = user!.uid;
  
 final userdata2 = await  FirebaseFirestore.instance.collection('Users')
                       .where('uid', isEqualTo: uid).get()
      .then((snapShot) => snapShot.docs.map((e) => e.data()['type']));
    
  ;

  
                       
  //  print(currentUser);
  //get all data
  // CollectionReference users = FirebaseFirestore.instance.collection('Users');
  // final allData = await users.doc("Users/${FirebaseAuth.instance.currentUser!.uid}").get();

  // print("Data collection start");
  
}
