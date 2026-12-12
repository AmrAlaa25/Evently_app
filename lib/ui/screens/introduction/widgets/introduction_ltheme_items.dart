import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeItems extends StatelessWidget {
   const ThemeItems({super.key,required this.icon1,required this.icon2});
final Widget icon1;
final Widget icon2;
  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<AppThemeProvider>(context);
    var languageProvider=Provider.of<AppLanguageProvider>(context);
    var width=context.width;
    var height=context.height;
    return Row(
      spacing:width*0.02,
      children:[
        Text(AppLocalizations.of(context)!.theme,style:Theme.of(context).textTheme.headlineSmall,),
        Spacer(),
        InkWell(
          onTap:(){
           themeProvider.changeTheme(ThemeMode.dark);
          } ,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal:width*0.05,vertical:height*0.01  ),
            decoration:BoxDecoration(borderRadius: BorderRadius.circular(8),color:themeProvider.isDarkMode()?Theme.of(context).primaryColor:Theme.of(context).highlightColor  ),
            child:icon1,
          ),
        ),
        InkWell(
          onTap:(){
            themeProvider.changeTheme(ThemeMode.light);

          } ,
          child: Container(
            margin:EdgeInsets.only(right:width*0.03 ) ,
            padding: EdgeInsets.symmetric(horizontal:width*0.05,vertical:height*0.01  ),
            decoration:BoxDecoration(borderRadius: BorderRadius.circular(8),color:themeProvider.isDarkMode()?Theme.of(context).highlightColor:Theme.of(context).primaryColor ),
            child:icon2,
        ))
      ],

    );
  }
}
