import 'dart:math';

import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/home_provider.dart';
import 'package:evently_app/ui/screens/home/tabs/home/widgets/Header_Section.dart';
import 'package:evently_app/ui/screens/home/tabs/home/widgets/List_Section.dart';
import 'package:evently_app/ui/screens/home/tabs/home/widgets/TabBar_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late AppThemeProvider themeProvider;
 late AppLanguageProvider languageProvider;

  Widget build(BuildContext context) {
    var width =context.width ;
    var height=context.height;
    themeProvider=Provider.of<AppThemeProvider>(context);
    languageProvider=Provider.of<AppLanguageProvider>(context);
    return ChangeNotifierProvider(
      create: (context) =>HomeProvider() ,
      builder:(context, child){
        return  Column(
          spacing: height*0.02,
          children: [
            HeaderSection(),
            TabBarSection(),
            ListSection(),
          ],
        );
      } ,
    );
  }



}
