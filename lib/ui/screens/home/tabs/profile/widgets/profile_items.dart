import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileItems extends StatelessWidget {
  ProfileItems({super.key,required this.text,required this.item});
final String text;
final Widget item;

  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
    var themeProvider=Provider.of<AppThemeProvider>(context);
    return Container(
      decoration:BoxDecoration(color:Theme.of(context).highlightColor
          ,borderRadius: BorderRadius.circular(16),border:Border.all(
          color:Theme.of(context).dividerColor,
        width: 2,
      ) ) ,
child:ListTile(
  title: Text(text,style: themeProvider.isDarkMode()? AppStyle.medium16White  :AppStyle.medium16black,),
trailing:item ,

) ,

    );

  }
}
