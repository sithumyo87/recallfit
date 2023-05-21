import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  
  @override
  Widget build(BuildContext context) {
    var mSize = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/image/account.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: mSize.height/1.9,),
                Text("Get Fit, \nGet Strong, \nGet Healthy!",style: Constant.buildTitle(28)),
                 SizedBox(height: 15,),
                 Text("Welcome to our fitness training program designed to help you achieve your goals and transform your body and mind",textAlign: TextAlign.justify,style: TextStyle(color: Colors.white,fontSize: 12, height: 1.5),),
                  SizedBox(height: 30,),
                 Row(
                   children: [
                     SizedBox(
                      width: 150,
                      height: 50,
                       child: ElevatedButton(
            onPressed: () {},
            child: Text('Sign Up'),
            style: ElevatedButton.styleFrom( primary: Constant.primary,
              onPrimary: Colors.white,shape: StadiumBorder()),
          )
                     ),
                     SizedBox(width: 10,),
                     SizedBox(
                      width: 150,
                      height: 50,
                       child: OutlinedButton(
            onPressed: () {},
            child: Text('Sign In'),
            style: ElevatedButton.styleFrom(side: BorderSide(width: 2.0, color: Constant.primary),
              onPrimary: Colors.white,shape: StadiumBorder()),
          )
                     )
                   ],
                 ),
          
              ],
            ),
          ),
         
        ],
      )
    );
  }
}