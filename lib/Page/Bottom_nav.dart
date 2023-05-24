import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:workout/Constant.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({Key? key,required this.selectedIndex}) : super(key: key);

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
    
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            backgroundColor: Constant.primary,
      
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_gymnastics),
            label: 'Workout',
            backgroundColor: Constant.primary,
          ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.archive),
          //   label: 'Archieve',
          //   backgroundColor: Constant.primary,
          // ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
            backgroundColor: Constant.primary,
          ),
        ],
        currentIndex: selectedIndex,
        selectedItemColor: Constant.primary,
        onTap: (index){
   switch (index) {
     case 0:
       Navigator.pushNamed(context, '/');
     break;
     case 1:
       Navigator.pushNamed(context, '/workout');
     break;
     case 2:
       Navigator.pushNamed(context, '/archieve');
     break;
     case 3:
       Navigator.pushNamed(context, '/setting');
     break;
 }
        }
        
      );
  }
}