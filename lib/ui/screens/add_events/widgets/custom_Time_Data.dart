import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomTimeOrData extends StatelessWidget {
   CustomTimeOrData({super.key,required this.icon,required this.eventDateOrTime,required this.chooseDateOrTime,required this.onPressed });
final IconData icon;
final String  eventDateOrTime;
final String  chooseDateOrTime;
final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<AppThemeProvider>(context);
    return   Row(
      spacing:context.width*0.03 ,
      children: [
        Icon(icon,size:25,color:Theme.of(context).primaryColor ,),
        Text(eventDateOrTime,style:themeProvider.isDarkMode()?AppStyle.medium16White: AppStyle.medium16black,),
        Spacer(),
        TextButton(onPressed:onPressed,
            child: Text( chooseDateOrTime ,
                style:themeProvider.isDarkMode()?AppStyle.regular14mainDark.copyWith(
                    decoration:TextDecoration.underline,
                    decorationColor:Theme.of(context).primaryColor,
                    decorationThickness: 1
                ) : AppStyle.regular14mainLight.copyWith(
                    decoration:TextDecoration.underline,
                    decorationColor:Theme.of(context).primaryColor,
                    decorationThickness: 1
                ) ))
      ],

    );
  }
}
