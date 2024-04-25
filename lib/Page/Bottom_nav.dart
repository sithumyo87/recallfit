import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:workout/Constant.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({Key? key, required this.selectedIndex}) : super(key: key);

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
//     return BottomNavigationBar(

//         items: const <BottomNavigationBarItem>[
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: 'Home',
//             backgroundColor: Constant.primary,

//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.sports_gymnastics),
//             label: 'Workout',
//             backgroundColor: Constant.primary,
//           ),
//           // BottomNavigationBarItem(
//           //   icon: Icon(Icons.archive),
//           //   label: 'Archieve',
//           //   backgroundColor: Constant.primary,
//           // ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.settings),
//             label: 'Settings',
//             backgroundColor: Constant.primary,
//           ),
//         ],
//         currentIndex: selectedIndex,
//         selectedItemColor: Constant.primary,
//         onTap: (index){
//    switch (index) {
//      case 0:
//        Navigator.pushNamed(context, '/');
//      break;
//      case 1:
//        Navigator.pushNamed(context, '/workout');
//      break;
//      case 2:
//        Navigator.pushNamed(context, '/archieve');
//      break;
//      case 3:
//        Navigator.pushNamed(context, '/setting');
//      break;
//  }
//         }

//       );
    return Container(
      color: Colors.black,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: GNav(
            backgroundColor: Colors.black,
            color: Colors.white,
            activeColor: Colors.white,
            tabBackgroundColor: Colors.grey.shade800,
            selectedIndex: selectedIndex,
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
                  break;
                case 3:
                  Navigator.pushNamed(context, '/diet');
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
}
