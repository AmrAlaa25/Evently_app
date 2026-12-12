import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeBottomSheet extends StatefulWidget {
  const ThemeBottomSheet({super.key});

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
var themeProvider=Provider.of<AppThemeProvider>(context);
var languageProvider=Provider.of<AppLanguageProvider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal:width*0.04,
          vertical: height*0.02),
      child: Column(
        spacing:height*0.04 ,
        mainAxisSize: MainAxisSize.min,
       crossAxisAlignment: CrossAxisAlignment.start,
        children: [
InkWell(
onTap: (){
  //todo change  to dark theme
themeProvider.changeTheme(ThemeMode.dark);


},
  child:themeProvider.isDarkMode()?
      selectedThemeWidget(theme:AppLocalizations.of(context)!.dark ):
      unSelectedThemeWidget(theme: AppLocalizations.of(context)!.dark)

),
          InkWell(onTap: (){
               //todo change Theme to light
            themeProvider.changeTheme(ThemeMode.light);


          },

              child:!themeProvider.isDarkMode()?selectedThemeWidget(theme:AppLocalizations.of(context)!.light) :unSelectedThemeWidget(theme: AppLocalizations.of(context)!.light) ,)


        ],
      ),
    );
  }

Widget selectedThemeWidget({required String theme }){

    return  Row(

      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(theme,style:AppStyle.semi20Black,),
        Icon(Icons.check,size: 30,color:AppColors.mainColorDark ,)
      ],
    );
}

Widget unSelectedThemeWidget({required String  theme}){

    return Text(theme,style:AppStyle.semi20Black,) ;
}}
