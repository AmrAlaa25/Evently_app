import 'package:flutter/material.dart';
import "package:evently_app/core/utils/app_assets.dart";


class CategoryModel {
  int id;
  String nameAr;
  String nameEn;
  String imageLight ;
  String imageDark ;
  IconData icon;
CategoryModel({required this.id,required this.nameEn,required this.nameAr,required this.imageLight,required this.imageDark,required this.icon,});

static List<CategoryModel>getAllCategories(){

return[
 CategoryModel(
     id:0 ,
     nameEn: 'All', 
     nameAr: 'الكل', 
     imageLight: '',
     imageDark: '',
     icon:Icons.grid_view_outlined
 ) , CategoryModel(
     id:1 ,
     nameEn: 'Sport',
     nameAr: 'الرياضة',
      imageLight: AppAssets.sportLight,
     imageDark: AppAssets.sportDark,
     icon:Icons.directions_bike_outlined
 ) , CategoryModel(
     id:2 ,
     nameEn: 'Birthday',
     nameAr: 'عيد الميلاد',
     imageLight:AppAssets.birthDayLight ,
     imageDark: AppAssets.birthDayDark,
     icon:Icons.cake_rounded
 ) , CategoryModel(
     id:3 ,
     nameEn: 'Book club',
     nameAr: 'نادي الكتاب',
     imageLight: AppAssets.bookClubLight,
     imageDark: AppAssets.bookClubDark,
     icon:Icons.bookmark_border_outlined
 ) , CategoryModel(
     id:4 ,
     nameEn: 'Exhibition',
     nameAr: 'المعرض',
     imageLight: AppAssets.exhibitionLight,
     imageDark: AppAssets.exhibitionDark,
     icon:Icons.menu_book
 ) , CategoryModel(
     id:5 ,
     nameEn: 'meeting',
     nameAr: 'اجتماع',
     imageLight:AppAssets.MeetingLight,
     imageDark: AppAssets.MeetingDark,
     icon:Icons.laptop_mac_outlined
 ) ,
  
  
  
  
];
  


}
static List<CategoryModel>getCategories()=>getAllCategories().sublist(1);
 String getName(String languageCode)=>languageCode=='ar'? nameAr : nameEn;
 String getImage(bool isDark)=>isDark? imageDark : imageLight;

}