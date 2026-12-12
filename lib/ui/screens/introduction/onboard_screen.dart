import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/ui/screens/introduction/widgets/introduction_language_items.dart';
import 'package:evently_app/ui/screens/introduction/widgets/introduction_ltheme_items.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OnboardScreen extends StatelessWidget {
  const OnboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var width = context.width;
    var height = context.height;
    return Scaffold(
      body:SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal:width*0.015),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
           spacing:height*0.015 ,
            children: [
              Center(child: Image.asset(themeProvider.isDarkMode()?AppAssets.logo2Dark:AppAssets.logo2light)),
              Image.asset(themeProvider.isDarkMode()?AppAssets.onBoardingImg1Dark:AppAssets.onBoardingImg1Light,fit:BoxFit.contain ,width:double.infinity,height:height*0.45 ,),
          Text(AppLocalizations.of(context)!.intro_title1,style: Theme.of(context).textTheme.headlineLarge,),
          Text(AppLocalizations.of(context)!.intro_body1,style: Theme.of(context).textTheme.bodyLarge),
              LanguageItems(language1:AppLocalizations.of(context)!.english , language2: AppLocalizations.of(context)!.arabic),
          ThemeItems(
              icon1:themeProvider.isDarkMode()?Icon(Icons.dark_mode_rounded,color:AppColors.whiteColor ,) : Icon(Icons.dark_mode_outlined,color:AppColors.mainColorLight ,)

              , icon2: themeProvider.isDarkMode()?Icon(Icons.light_mode_outlined,color:AppColors.whiteColor) : Icon(Icons.light_mode,color:AppColors.whiteColor),
          ),
InkWell(
  onTap: (){
   Navigator.of(context).pushReplacementNamed(AppRoutes.introScreen);
    
  },
  child: Container(
    margin:EdgeInsets.symmetric(vertical:height*0.01 ) ,
    padding:EdgeInsets.symmetric(vertical:height*0.02,horizontal: width*0.02) ,
    alignment:Alignment.center ,
   width:double.infinity,
   decoration:BoxDecoration(borderRadius: BorderRadius.circular(16),color:Theme.of(context).primaryColor ),
    child:Text(AppLocalizations.of(context)!.next1,style:AppStyle.medium20White ,) ,
    
    
  ),
)



            ],

          ),
        ),
      ) ,

    );
  }

}
