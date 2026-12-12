import 'package:flutter/material.dart';

class AppThemeProvider extends ChangeNotifier {
  ThemeMode appTheme=ThemeMode.dark;

void changeTheme(ThemeMode newTheme){
  if(appTheme==newTheme){
    return;
  }
  else{
    appTheme=newTheme;
  notifyListeners();
  }
}
bool isDarkMode(){

  return appTheme==ThemeMode.dark ;

}
}
