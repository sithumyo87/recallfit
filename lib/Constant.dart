import 'package:flutter/material.dart';

class Constant {
  static const primary = const Color(0xFF3498db);

  static buildTitle(double size) {
    return TextStyle(
        fontSize: size,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF3498db));
  }

  static imageLoadingNetwork(String imageName) {
    return Image.network(
        imageName,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
      return child;
    }, loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) {
        return child;
      } else {
        return Center(
          child: CircularProgressIndicator(),
        );
      }
    });
  }
  
  static imageLoadingNetworkForProgram(String imageName,double mSize) {
    return Image.network(imageName,
        fit: BoxFit.cover, width: mSize, height: 130,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
      return child;
    }, loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) {
        return child;
      } else {
        return Center(
          child: CircularProgressIndicator(),
        );
      }
    });
  }

  static Future buildText() {
    return new Future.delayed(
        const Duration(seconds: 2), () => print('waiting'));
  }

  static String trainingCat(String id){
    if(id == "1"){
      return "Chest";
    }else if(id == "2"){
      return "Back";
    }else if(id == "3"){
      return "Shoulder";
    }else if(id == "4"){
      return "Leg";
    }
    return "";
  }

  static SnackBar snackBar1(){
    return  SnackBar(
    content: const Text(
      'Internet Connected',
      style: TextStyle(color: Colors.white),
    ),
    backgroundColor: Colors.green,
  );
  }

   static SnackBar snackBar2(){
    return  SnackBar(
    content: const Text(
      'No Internet Connection',
      style: TextStyle(color: Colors.white),
    ),
    backgroundColor: Colors.red,
  );
  }
  
}



