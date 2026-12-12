import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier{
  int tabIndex=0;

  void changeIndex(int newIndex){
    tabIndex=newIndex;
notifyListeners();
  }



}