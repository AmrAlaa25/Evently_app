import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/ui/common/widgets/custom_elevated_button.dart';
// import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<AppThemeProvider>(context);
    return Scaffold(
      appBar:AppBar(
      leading:Container(
        margin:EdgeInsetsDirectional.only(
          start:context.width*0.04,
          top:context.height*0.01,
          bottom:context.height*0.01

        ),
        decoration:BoxDecoration(
          color:Theme.of(context).highlightColor,
          borderRadius:BorderRadius.circular(8),
border: Border.all(
  color:Theme.of(context).dividerColor,
  width: 2,
)
        ) ,
        child:IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon:Icon(Icons.arrow_back_ios_new_outlined),color:themeProvider.isDarkMode()?AppColors.whiteColor:AppColors.mainColorLight,) ,
      ),
        title:Text(AppLocalizations.of(context)!.forget_password,style:Theme.of(context).textTheme.displayLarge ,) ,
centerTitle: true,



      ) ,
      body:SafeArea(
        child: Padding(
          padding:EdgeInsetsGeometry.symmetric(
            horizontal: context.width*0.04
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
              Image.asset(themeProvider.isDarkMode()?AppAssets.forgetPassImgDark:AppAssets.forgetPassImgLight),
          SizedBox(height:context.height*0.05 ,),
          CustomElevatedButton(onPressed: (){},
            verticalPadding:context.height*0.01 ,
            child:Text(AppLocalizations.of(context)!.reset_password,style:AppStyle.medium20White ,),),
                ],


          ),
        ),
      ) ,

    );
  }
}
