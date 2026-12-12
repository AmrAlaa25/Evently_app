
import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:flutter/material.dart';

class DialogUtils {


  static void showLoading({required BuildContext context,required String message}){
    showDialog(context: context,
        barrierDismissible: false
        , builder:(context) => AlertDialog(
           content:Row(
             spacing:context.width*0.06 ,
             mainAxisAlignment:MainAxisAlignment.center ,
             children:
             [
              CircularProgressIndicator( color:AppColors.mainColorLight,),
               Text(message,style:AppStyle.medium18mainLight,),
             ],
           ) ,
         ),

    );
  }
  static void hideLoading({required BuildContext context}){
    Navigator.pop(context);
  }

static void showMessage({required BuildContext context,required String message,String title='',
  String?posAction,VoidCallback ? onPosAction,String?negAction,VoidCallback?onNegAction }){
List<Widget>actions=[];
if(posAction!=null){
actions.add(
  TextButton(onPressed: (){

    Navigator.pop(context);
    onPosAction?.call();
  },

      child:Text(posAction,style: AppStyle.medium18mainLight,))

);

}
if(negAction!=null){
 actions.add(TextButton(onPressed:(){
   Navigator.pop(context);
   onNegAction?.call();

 }, child:Text(negAction,style:AppStyle.medium18mainLight,)));

}

    showDialog(context: context,

        builder: (context) =>AlertDialog(
          content: Text(message,style:AppStyle.semi24mainLight,),
          title:Text(title,style:AppStyle.medium18mainLight,),
          actions: actions,


        ),
    );


}










}