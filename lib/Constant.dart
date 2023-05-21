import 'package:flutter/material.dart';
class Constant{
  static const Color primary = Color.fromARGB(255, 255, 149, 0);

  static buildTitle(double size){
     return TextStyle(fontSize:size,fontWeight: FontWeight.bold,color: Color.fromARGB(255, 255, 149, 0));
  }
}