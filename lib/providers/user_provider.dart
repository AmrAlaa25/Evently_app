import 'package:evently_app/models/myUser.dart';
import 'package:flutter/material.dart';


class UserProvider extends ChangeNotifier {
  MyUser ? currentUser;
   void updateUser(MyUser newUser){
     currentUser=newUser;
notifyListeners();
   }
}