import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageBottomSheet extends StatefulWidget {
  const LanguageBottomSheet({super.key});

  @override
  State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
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
  //todo change language to english
languageProvider.changeLanguage('en');


},
  child:languageProvider.appLanguage=='en'?
      selectedLanguageWidget(language: AppLocalizations.of(context)!.english):
      unSelectedLanguageWidget(language: AppLocalizations.of(context)!.english )

),
          InkWell(onTap: (){
               //todo change language to arabic
            languageProvider.changeLanguage('ar');

             },

              child:languageProvider.appLanguage=='ar'?selectedLanguageWidget(language:AppLocalizations.of(context)!.arabic) :unSelectedLanguageWidget(language: AppLocalizations.of(context)!.arabic) ,)


        ],
      ),
    );
  }

Widget selectedLanguageWidget({required String language}){

    return  Row(

      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(language,style:AppStyle.semi20Black,),
        Icon(Icons.check,size: 30,color:AppColors.mainColorDark ,)
      ],
    );
}Widget unSelectedLanguageWidget({required String language}){

    return Text(language,style:AppStyle.semi20Black,) ;
}
}
