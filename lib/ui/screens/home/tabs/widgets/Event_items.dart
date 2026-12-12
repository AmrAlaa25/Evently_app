import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../models/events.dart';

class EventItems extends StatelessWidget {
 EventItems({super.key,required this.event });
Event event ;
  late UserProvider userProvider;
  Widget build(BuildContext context) {
    var width =context.width ;
    var height=context.height;
    var themeProvider=Provider.of<AppThemeProvider>(context);
    userProvider=Provider.of(context);
    bool isFav= event.userFav.contains(userProvider.currentUser!.id)  ;
    return Container(
      height: height*0.24,
      decoration:BoxDecoration(
       borderRadius:BorderRadius.circular(16),
        border:Border.all(
          color:Theme.of(context).dividerColor,
          width:1,
        ),
        image: DecorationImage(image:AssetImage(themeProvider.isDarkMode()? event.darkImage :event.lightImage) ),
      ) ,
      child:Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment:CrossAxisAlignment.start ,
        children: [
          Container(
            padding:EdgeInsets.symmetric(horizontal:width*0.02,
                vertical:height*0.01) ,
            margin:EdgeInsets.symmetric(horizontal:width*0.02,
                vertical:height*0.01)  ,
            decoration:BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color:Theme.of(context).highlightColor,
                border: Border.all(
                  color:Theme.of(context).dividerColor,
                  width:1,
                )
            ) ,
            child: Text(DateFormat("dd/MMM").format(event.eventDate),style:Theme.of(context).textTheme.titleMedium,)  ,
          ),
          Container(
            padding:EdgeInsets.symmetric(horizontal:width*0.02,
                vertical:height*0.01)  ,
            margin: EdgeInsets.symmetric(horizontal:width*0.02,
                vertical:height*0.009) ,
            decoration:BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color:Theme.of(context).highlightColor,
                border: Border.all(
                  color:Theme.of(context).dividerColor,
                  width:1,
                )
            ) ,
            child: Row(
              spacing:width*0.02 ,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(event.title,style:Theme.of(context).textTheme.displaySmall ,)),
                Text(event.userFav.length.toString(),style:TextStyle(
                  color: Theme.of(context).primaryColor
                ) ,),
                InkWell(
                    onTap:() {
                    toggleFavorite(event);
                    } ,
                    child:Icon(isFav? Icons.favorite_rounded:Icons.favorite_border_outlined,color:Theme.of(context).primaryColor ,)),
              ],
            ) ,
          ),

          
        ],

      ) ,


    ) ;
  }
void toggleFavorite(Event event)async{
  CollectionReference<Event> collection=FirebaseUtils.getEventCollection();
String userId=userProvider.currentUser!.id;
if(event.userFav.contains(userId)){
  event.userFav.remove(userId);
}else{
  event.userFav.add(userId);
}
await collection.doc(event.eventId).update(event.toJson());

}



}
