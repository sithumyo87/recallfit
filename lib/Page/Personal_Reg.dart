import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter/material.dart';
import 'package:workout/Constant.dart';
import 'package:workout/api/apilink.dart';
import 'package:workout/util/Loading.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'dart:convert';
import 'package:workout/Page/Home.dart';


class PersonalReg extends StatefulWidget {
  const PersonalReg({super.key});

  @override
  State<PersonalReg> createState() => _PersonalRegState();
}

class _PersonalRegState extends State<PersonalReg> {
  final ageController = TextEditingController();
  final weightController = TextEditingController();
  final heightController = TextEditingController();
  final genderController = TextEditingController();
   late int _selectedYear;
  late int _selectedMonth;
  late int _selectedDate;
  int _groupValue = 0;
  String? userId;
   @override
  void initState() {
    // accountUpdate();
    _selectedYear = DateTime.now().year;
    getUserData();
    super.initState();
  }

  void getUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = prefs.getInt("id").toString();
      print("this is userId${userId}");
      // print("this is accou")
    });
  }

  void accountUpdate() async {
    try {
      // print(userId);
      var response = await http.post(

          // ignore: unnecessary_brace_in_string_interps
          Uri.parse('${apiPath}/bodyGender/${userId}'),
          body: {
            'age':
                "${_selectedYear}-${_selectedMonth.toString().padLeft(2, '0')}-${_selectedDate}",
            'weight': weightController.text,
            'height': heightController.text,
            'gender': _groupValue.toString(),
          });

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        print(data);
        SharedPreferences prefs = await SharedPreferences.getInstance();
        // await prefs.setString("name", data["user"]["name"]);
        await prefs.setString("age", data["user"]["age"]);
        await prefs.setInt("gender", int.parse(data["user"]["gender"]));
        await prefs.setInt("height", int.parse(data["user"]["height"]));
        await prefs.setInt("weight", int.parse(data["user"]["weight"]));
      } else {
        // Navigator.pop(context);
        showAlertDialog('wrong credentials!', context);
        print('failed');
      }
    } catch (e) {
      Navigator.pop(context);
      print(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
     var mSize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text(""),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Personal Information", style: Constant.buildTitle(25),),
            Text("Enter the weight(KG) height(CM) Date of Birth and Gender For your data and We collect data to make progress your body.",style: TextStyle(color: Colors.grey,letterSpacing: 1,fontSize: 12),),
            SizedBox(height: 10,),
              formWiget("Weight ", weightController, Icons.monitor_weight_sharp,
                'Weight(Kg)', 'Enter Weight(Kg)'),
            formWiget("Height ", heightController, Icons.emoji_people,
                "Height(cm)", "Enter Height(cm)"),
                Text("Date of Birth",
              style: Constant.buildTitle(15),
            ),
                Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 100,
                child: CupertinoDatePicker(
                  backgroundColor: Colors.blue,
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: DateTime(_selectedYear),
                  minimumYear: 1900,
                  maximumYear: DateTime.now().year,
                  onDateTimeChanged: (DateTime newDateTime) {
                    setState(() {
                      _selectedYear = newDateTime.year;
                      _selectedMonth = newDateTime.month;
                      _selectedDate = newDateTime.day;

                      // print(_selectedMonth);
                    });
                  },
                ),
              ),
            ),
            Text("Gender",
              style: Constant.buildTitle(15),),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3,horizontal: 8),
              child: Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    // Text('Gender', style: TextStyle(fontSize: 18,color: Colors.white)),
                    Container(
                      child: Column(
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Expanded(
                                flex: 1,
                                child: RadioListTile(
                                  value: 0,
                                  groupValue: _groupValue,
                                  title: Text(
                                    "Male",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  tileColor: Colors.blue,
                                  onChanged: (newValue) =>
                                      setState(() => _groupValue = newValue!),
                                  activeColor: Colors.black,
                                  selected: false,
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: RadioListTile(
                                  value: 1,
                                  groupValue: _groupValue,
                                  title: Text("Female",
                                      style: TextStyle(color: Colors.white)),
                                  tileColor: Colors.blue,
                                  onChanged: (newValue) =>
                                      setState(() => _groupValue = newValue!),
                                  activeColor: Colors.black,
                                  selected: false,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
              Expanded(
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              SizedBox(
                                width: mSize.width/2.2,
                                child: InkWell(
                                  
                                  child: ElevatedButton(
                                                    child: Text("SKIP".toUpperCase(),
                                                        style: TextStyle(fontSize: 14)),
                                                    style: ButtonStyle(
                                                        foregroundColor:
                                    MaterialStateProperty.all<Color>(Colors.white),
                                                        backgroundColor:
                                    MaterialStateProperty.all<Color>(Constant.primary),
                                                        shape:
                                    MaterialStateProperty.all<RoundedRectangleBorder>(
                                        RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(18.0),
                                            side: BorderSide(color: Constant.primary)))),
                                                    onPressed: () =>{
                                                      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => Home())),
                                                    }),
                                ),
                              ),
                                            SizedBox(
                          width: mSize.width / 2.2,
                          child: ElevatedButton(
                          child: Text("Continue".toUpperCase(),
                              style: TextStyle(fontSize: 14)),
                          style: ButtonStyle(
                              foregroundColor:
                                  MaterialStateProperty.all<Color>(Colors.white),
                              backgroundColor:
                                  MaterialStateProperty.all<Color>(
                                    Colors.transparent),
                              shape:
                                  MaterialStateProperty.all<RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(18.0),
                                          side: BorderSide(color: Constant.primary)))),
                          onPressed: () =>{
                            accountUpdate(),
              // accountUpdateByBackend()
              showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text("Successfully Added!"),
                      // content: Text(content),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                    builder: (context) => Home()));
                            ;
                          },
                          child: Text("Done"),
                        )
                      ],
                    );
                  }),
                          }
                            
                                      ),
                                            )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height:20,
                      )
          ],
        ),
      ),
    );
  }

  Widget formWiget(String name, TextEditingController textController, icon,
      [labelText, hintTxt]) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: TextFormField(
        keyboardType: TextInputType.number,
        controller: textController,
        decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: Constant.primary,
            ),
            border: OutlineInputBorder(),
            enabledBorder: const OutlineInputBorder(
              borderSide: const BorderSide(color: Constant.primary, width: 0.0),
            ),
            labelText: labelText,
            labelStyle: TextStyle(color: Constant.primary),
            hintText: hintTxt),
        style: TextStyle(fontSize: 14, color: Colors.white),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Pls Add ${name}။";
          }
        },
      ),
    );
  }

   void showAlertDialog(String title, BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(title),
            // content: Text(content),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: title != 'Unauthorized' ? Text('CLOSE') : Text('OKAY'),
              )
            ],
          );
        });
  }

}