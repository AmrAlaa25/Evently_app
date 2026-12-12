import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/models/category_model.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CategoryItems extends StatelessWidget {
bool isSelected;
CategoryModel category;
 CategoryItems({super.key,required this.isSelected,required this.category});

  @override
  Widget build(BuildContext context) {
    var languageProvider=Provider.of<AppLanguageProvider>(context);
    var themeProvider=Provider.of<AppThemeProvider>(context);
    var width=context.width;
    var height=context.height;
    return  Container(
      padding:EdgeInsets.symmetric(
        horizontal:width*0.04,
        vertical:height*0.01

      ) ,
      decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(16),
        color: isSelected?Theme.of(context).primaryColor:Theme.of(context).highlightColor,
        border:Border.all(
          color:isSelected?Colors.transparent: Theme.of(context).dividerColor,



        )
      ) ,
child:Row(
  spacing:width*0.02 ,
  children: [
    Icon(category.icon,color:isSelected? AppColors.whiteColor : Theme.of(context).primaryColor,),
    Text(category.getName(languageProvider.appLanguage),style:isSelected? AppStyle.medium16White:(!themeProvider.isDarkMode())?AppStyle.medium16black:AppStyle.medium16White,),
  ],
) ,

    );
  }
}
