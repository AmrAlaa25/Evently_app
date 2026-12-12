import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/ui/screens/add_events/addEvent.dart';
import 'package:evently_app/ui/screens/home/tabs/favourite/favourite_tab.dart';
import 'package:evently_app/ui/screens/home/tabs/home/home_tab.dart';
import 'package:evently_app/ui/screens/home/tabs/profile/profile_Tab.dart';
import 'package:flutter/material.dart';

class  HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
int selectIndex=0;
List<Widget>tabsList=[
  HomeTab(),
  FavouriteTab(),
  ProfileTab()
];
  @override
  Widget build(BuildContext context) {
    var width =context.width;
    var height =context.height;
  return Scaffold(
    bottomNavigationBar:BottomNavigationBar(
        currentIndex:selectIndex ,
        onTap:(value) {
          selectIndex=value;
          setState(() {

          });
        } ,
        items: [

          _builtBottomNavigationItem(
    isSelected:selectIndex==0,
    selected:Icon(Icons.home_rounded ),
    unSelected:Icon(Icons.home_outlined ),
    label: AppLocalizations.of(context)!.home),
          _builtBottomNavigationItem(
    isSelected:selectIndex==1 ,
    selected:Icon(Icons.favorite ),
    unSelected:Icon(Icons.favorite_border ),
    label: AppLocalizations.of(context)!.favourite),
          _builtBottomNavigationItem(
    isSelected:selectIndex==2 ,
    selected:Icon(Icons.person_rounded),
    unSelected:Icon(Icons.perm_identity_rounded ),
    label: AppLocalizations.of(context)!.profile)
        ]),
floatingActionButton:FloatingActionButton(onPressed: (){

Navigator.of(context).pushNamed(AppRoutes.addEventScreen);
},
  child:Icon(Icons.add,color:AppColors.whiteColor ,size: 25,) ,) ,



body:SafeArea(child:Padding(
  padding:  EdgeInsets.symmetric(horizontal:width *0.04,vertical:height*0.02),
  child: tabsList[selectIndex],
)),

  );
  }

  BottomNavigationBarItem _builtBottomNavigationItem(
      {required bool isSelected, required Widget selected, required Widget unSelected, required String label}) {
    return BottomNavigationBarItem(
        label: label, icon: isSelected ? selected : unSelected);
  }
}