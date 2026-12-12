import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/models/category_model.dart';
import 'package:evently_app/providers/home_provider.dart';
import 'package:evently_app/ui/screens/home/tabs/widgets/category_items.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class TabBarSection extends StatelessWidget {
   TabBarSection({super.key});

  var selectedIndex=0;

  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
    var homeProvider=Provider.of<HomeProvider>(context);
    List<CategoryModel>listCategories=CategoryModel.getAllCategories();
    return DefaultTabController(length:listCategories.length,
        child:TabBar(
          onTap:homeProvider.changeIndex,
          isScrollable: true,
          indicatorColor:Colors.transparent,
          dividerColor: Colors.transparent,
          labelPadding:EdgeInsets.symmetric(horizontal:width*0.02 ) ,
tabAlignment:TabAlignment.start ,
          tabs: listCategories.map((category){
          return CategoryItems(isSelected:homeProvider.tabIndex ==category.id

              , category: category)  ;


        }).toList(),
        ));
  }
}
