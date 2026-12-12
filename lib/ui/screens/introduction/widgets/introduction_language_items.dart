import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageItems extends StatelessWidget {
  LanguageItems({super.key,required this.language1,required this.language2});
final String language2;
final String language1;

  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<AppThemeProvider>(context);
    var languageProvider=Provider.of<AppLanguageProvider>(context);
    var width=context.width;
    var height=context.height;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing:width*0.02,
      children:[
        Text(AppLocalizations.of(context)!.language,style:Theme.of(context).textTheme.headlineSmall,),
        Spacer(),
           InkWell(
            onTap:(){
              languageProvider.changeLanguage('en');

            } ,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal:width*0.06,vertical:height*0.01  ),
              decoration:BoxDecoration(borderRadius: BorderRadius.circular(8),color:languageProvider.appLanguage=='en'?Theme.of(context).primaryColor :Theme.of(context).highlightColor),
              child:Text(language1,style:languageProvider.appLanguage=='en'? AppStyle.regular14White:Theme.of(context).textTheme.labelSmall ,) ,
            ),
          ),

        InkWell(
          onTap:(){
            languageProvider.changeLanguage('ar');

            } ,
          child: Container(
            margin:EdgeInsets.only(right:width*0.03 ),
            padding: EdgeInsets.symmetric(horizontal:width*0.06,vertical:height*0.01  ),
            decoration:BoxDecoration(borderRadius: BorderRadius.circular(8),color:languageProvider.appLanguage=='ar'?Theme.of(context).primaryColor :Theme.of(context).highlightColor),
            child:Text(language2,style:languageProvider.appLanguage=='ar'? AppStyle.regular14White:Theme.of(context).textTheme.labelSmall ,),
        ))
      ]

    );
  }



}
