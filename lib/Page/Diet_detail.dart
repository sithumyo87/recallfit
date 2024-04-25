import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:workout/Constant.dart';
import 'package:workout/util/Loading.dart';

class DietDetail extends StatefulWidget {
  const DietDetail({super.key});

  @override
  State<DietDetail> createState() => _DietDetailState();
}

class _DietDetailState extends State<DietDetail> {
  int? id;
  @override
  Widget build(BuildContext context) {
    final data = (ModalRoute.of(context)!.settings.arguments ??
        <String, dynamic>{}) as Map;
    setState(() {
      id = data['id'];
    });
    print('Diet Id is $id');
    return Scaffold(
      appBar: AppBar(
        title: Text('Diet Plan Detail'),
      ),
      body:  FutureBuilder(
        future: Constant.buildText(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
             return Loading();
          } else {
            return Container(
        width: double.infinity,
        decoration: BoxDecoration(
            image: DecorationImage(
                colorFilter: new ColorFilter.mode(
                    Colors.black.withOpacity(0.2), BlendMode.dstATop),
                image: AssetImage("assets/image/body.png"),
                fit: BoxFit.cover)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  "Day $id",
                  style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Constant.primary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
               SizedBox(
                height: 20,
              ),
              Text(
                "Breakfast",
                style: Constant.buildTitle(25),
              ),
              Text(
                "Rice congee with boiled eggs, green tea",
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(height: 20,),
              Text(
                "Snack",
                style: Constant.buildTitle(25),
              ),
              Text(
                "Handful of mixed nuts, fresh fruit",
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Lunch",
                style: Constant.buildTitle(25),
              ),
              Text(
                " Grilled chicken stir-fry with mixed vegetables, brown rice",
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Snack",
                style: Constant.buildTitle(25),
              ),
              Text(
                "ကြက်သားဟင်း။ ငါးဟင်း",
                style: TextStyle(color: Colors.white),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Dinner",
                style: Constant.buildTitle(25),
              ),
              Text(
                "Tofu and vegetable curry, quinoa, steamed greens",
                style: TextStyle(color: Colors.white),
              ),

              Center(
                child: Container(
                  width: 100,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: ElevatedButton(
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Icon(Icons.check),
                          Text(
                            'Done',
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        ],
                      ),
                      onPressed: () {
                        print('Successfully log in ');
                        Navigator.pushNamed(context, '/diet');
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
          }
        },
      ),
    );
  }
}
