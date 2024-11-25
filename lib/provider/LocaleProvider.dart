import 'package:flutter/cupertino.dart';

class LocaleProvider with ChangeNotifier{
  Locale _locale = Locale('en','');
  
  Locale get locale => _locale;

  void setEnglish(){
    _locale = Locale('en','');
    print("This is engilis");
    notifyListeners();
  }

  void setMyanmar() {
    _locale = Locale('my', '');
    print("THis is myanamr");
    notifyListeners();
  }
}