// import 'package:cloud_firestore/cloud_firestore.dart';

// class UserModel {
//   final String ?id;
//   final String type;
//   final String access_time;

//   const UserModel({this.id,required this.type,required this.access_time});

//   toJson(){
//     return {"type":type,"access_time":access_time};
//   }

//   factory UserModel.fromSnapshot(DocumentSnapshot<Map<String,dynamic>> document){
//     final data = document.data()!;
//     return UserModel(type: data['type'], access_time: data["access_time"]);
//   }

// }