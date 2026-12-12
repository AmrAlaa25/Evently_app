import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:evently_app/ui/screens/home/tabs/profile/Theme/Theme_bottom_sheet.dart';
import 'package:evently_app/ui/screens/home/tabs/profile/language/language_bottom_sheet.dart';
import 'package:evently_app/ui/screens/home/tabs/profile/widgets/profile_items.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    var languageProvider=Provider.of<AppLanguageProvider>(context);
    var userProvider=Provider.of<UserProvider>(context);
    var themeProvider=Provider.of<AppThemeProvider>(context);
    var width=context.width;
    var height=context.height;

    return  Padding(
      padding: EdgeInsets.symmetric(vertical: height*0.04),
      child: Column(

      spacing:  height*0.02,
     children: [
       CircleAvatar(
         radius: 50,
         backgroundImage:AssetImage(AppAssets.profile) ,
       ),
       Text(userProvider.currentUser!.name,style:Theme.of(context).textTheme.headlineLarge ,),
       Text(userProvider.currentUser!.email,style:Theme.of(context).textTheme.labelSmall ,),
       SizedBox(height:height*0.01 ,),

       ProfileItems(text:AppLocalizations.of(context)!.dark_mode ,
  item:Switch(
      value: themeProvider.isDarkMode(),
      onChanged: (value) {
themeProvider.changeTheme(value?ThemeMode.dark:ThemeMode.light);
      },
  activeTrackColor:Theme.of(context).primaryColor ,
    inactiveThumbColor:AppColors.whiteColor ,
trackOutlineColor: WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
  if (states.contains(WidgetState.selected)) {
    return Colors.transparent;
  }
  return AppColors.secTextColorDark; // Use the default color.
},

  ) ,),),


       ProfileItems(text:AppLocalizations.of(context)!.language,
  item:IconButton(onPressed: (){
    showLanguageBottomSheet();

  }, icon: Icon(Icons.arrow_forward_ios_rounded,size:30,color:Theme.of(context).primaryColor  ,))),
       ProfileItems(text:AppLocalizations.of(context)!.logout,
  item:IconButton(onPressed:(){
  Navigator.of(context).pushReplacementNamed(AppRoutes.loginScreen);

  },icon:Icon(Icons.logout,color:AppColors.redColor )  ,)),

     ],


      ),
    );

  }

  void showLanguageBottomSheet(){
showModalBottomSheet(

    context: context,

    builder: (context) => LanguageBottomSheet(),
);


  }
  void showThemeBottomSheet(){
showModalBottomSheet(
    context: context,
    builder: (context) => ThemeBottomSheet(),
);


  }
}
