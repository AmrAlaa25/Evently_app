import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
class AppTheme {
 static final ThemeData lightTheme=ThemeData(
   scaffoldBackgroundColor:AppColors.bg_light,
 primaryColor: AppColors.mainColorLight,
 dividerColor: AppColors.stokeWhiteColor,
   highlightColor: AppColors.whiteColor,
     bottomNavigationBarTheme:BottomNavigationBarThemeData(
         backgroundColor: AppColors.whiteColor,
selectedItemColor: AppColors.mainColorLight,
       unselectedItemColor:AppColors.disableColor,
selectedLabelStyle:AppStyle.regular12mainLight
         ,unselectedLabelStyle: AppStyle.regular12gray
     ),
     floatingActionButtonTheme:FloatingActionButtonThemeData(
       backgroundColor:AppColors.mainColorLight,
         shape:StadiumBorder()

     ) ,
appBarTheme:AppBarThemeData(
  backgroundColor:AppColors.bg_light,
  centerTitle:true,

) ,
     textTheme:TextTheme(
     headlineLarge:AppStyle.semi20Black,
     headlineMedium:AppStyle.medium20black ,
     bodyLarge:AppStyle.regular16grayLight ,
     headlineSmall:AppStyle.medium18mainLight,
     labelMedium:AppStyle.semi14White,
     labelSmall:AppStyle.regular14mainLight ,
     labelLarge:AppStyle.medium20White,
     bodyMedium:AppStyle.semi14mainLight ,
     bodySmall:AppStyle.regular14grayLight ,
     titleLarge:AppStyle.semi24mainLight,
     titleMedium: AppStyle.semi14mainLight,
     titleSmall:AppStyle.medium18mainLight,
     displayLarge:AppStyle.medium18black,
     displayMedium:AppStyle.semi16mainLight,
       displaySmall:AppStyle.medium14black
   )
 )
 ;
 static final ThemeData darkTheme=ThemeData(
     scaffoldBackgroundColor:AppColors.bg_dark ,
     primaryColor: AppColors.mainColorDark,
     dividerColor: AppColors.mainColorLight,
     highlightColor: AppColors.inputColor,
     bottomNavigationBarTheme:BottomNavigationBarThemeData(
backgroundColor: AppColors.bg_dark,
         selectedItemColor: AppColors.mainColorDark,
         unselectedItemColor:AppColors.disableColor,
         selectedLabelStyle:AppStyle.regular12mainDark
         ,unselectedLabelStyle: AppStyle.regular12gray
     ) ,
     floatingActionButtonTheme: FloatingActionButtonThemeData(
       backgroundColor:AppColors.mainColorDark,
         shape:StadiumBorder()
     ),
     appBarTheme:AppBarThemeData(
       backgroundColor:AppColors.bg_dark,
       centerTitle:true,
     ) ,

     textTheme:TextTheme(
         headlineLarge:AppStyle.semi20White,
         headlineMedium:AppStyle.medium20White ,
          bodyLarge:AppStyle.regular16grayDark,
         headlineSmall:AppStyle.medium18White,
         labelMedium:AppStyle.semi14White,
         labelSmall:AppStyle.regular14White ,
         labelLarge:AppStyle.medium20White ,
         bodyMedium:AppStyle.semi14White ,
         bodySmall:AppStyle.regular14grayDark,
         titleLarge:AppStyle.semi24White ,
         titleMedium: AppStyle.semi14mainDark,
         titleSmall:AppStyle.medium18mainDark,
       displayLarge:AppStyle.medium18White,
    displayMedium: AppStyle.semi16mainDark,
         displaySmall:AppStyle.medium14White

     )

 )
 ;


}