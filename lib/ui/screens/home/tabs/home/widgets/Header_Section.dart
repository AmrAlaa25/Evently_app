import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<AppThemeProvider>(context);
    var  languageProvider=Provider.of<AppLanguageProvider>(context);
    var  userProvider=Provider.of<UserProvider>(context);
    return Row(
      children: [
        Column(
          crossAxisAlignment:CrossAxisAlignment.start ,
          // spacing: height*0.005,
          children: [
            Text(AppLocalizations.of(context)!.welcome_back,style: Theme.of(context).textTheme.bodySmall,),
            Text(userProvider.currentUser!.name,style:Theme.of(context).textTheme.headlineMedium,),

          ],

        ),
        Spacer(),
        InkWell(
            onTap:() {
              if(themeProvider.isDarkMode()){
                themeProvider.changeTheme(ThemeMode.light);
              }
              else{
                themeProvider.changeTheme(ThemeMode.dark);

              }
            }
            ,
            child: Icon(themeProvider.isDarkMode()?Icons.dark_mode_outlined:Icons.light_mode_outlined,color:Theme.of(context).primaryColor,size: 30,)),
        InkWell(

          onTap: () {
            if(languageProvider.appLanguage=='en'){
              languageProvider.changeLanguage('ar');
            }else{
              languageProvider.changeLanguage('en');

            }

          },
          child: Container(
            padding:EdgeInsets.symmetric(horizontal:context.width*0.02,
                vertical:context.height*0.008 ) ,
            margin: EdgeInsetsDirectional.only(start:context.width*0.01),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color:Theme.of(context).primaryColor,
            ),
            child:Text(languageProvider.appLanguage.toUpperCase(),style:AppStyle.semi14White,) ,
          ),
        )

      ],
    );

  }
}
