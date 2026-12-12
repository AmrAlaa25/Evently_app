import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/l10n/app_localizations_ar.dart';
import 'package:evently_app/models/events.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:evently_app/ui/common/widgets/customTextField.dart';
import 'package:evently_app/ui/common/widgets/dialog_utils.dart';
import 'package:evently_app/ui/screens/home/tabs/widgets/Event_items.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavouriteTab extends StatelessWidget {
   FavouriteTab({super.key});
late UserProvider userProvider;
  @override
  Widget build(BuildContext context) {
    var width =context.width ;
    var height=context.height;
    userProvider=Provider.of<UserProvider>(context);
    return Column(
      spacing: height*0.02,
      children: [

        CustomTextField(
  hintText:AppLocalizations.of(context)!.search_event ,
  hintStyle:Theme.of(context).textTheme.bodySmall ,
  suffixIcon:Icon(Icons.search,size: 30,color:Theme.of(context).primaryColor ,) ,
),
        Expanded(child: StreamBuilder(

          stream: getEventFav(), builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
           if(snapshot.connectionState==ConnectionState.waiting){
             return Center(
               child: CircularProgressIndicator(),
             );

           } else if(snapshot.hasError){
             return Center(child:Text(snapshot.error.toString()) ,) ;

           }else{
            var event=snapshot.data??[];
            if(event.isEmpty){
              return Center(child: Text('No Favorite Found')) ;
              
            }
             return ListView.separated(
                 itemBuilder: (context, index) => EventItems(event:event[index], ) ,
                 separatorBuilder:(context, index){
                   return SizedBox(height:height*0.02);},
                 itemCount:event.length);

           }
        },

        ))




      ],
    );
  }
  Stream<List<Event>>getEventFav() {
    var collection=FirebaseUtils.getEventCollection();
    String userId=userProvider.currentUser!.id;
    Stream<QuerySnapshot<Event>> stream=collection.where('userFav',arrayContains:userId).snapshots();

return stream.map((event){

  return event.docs.map((e){

    return e.data();

  }).toList();
})   ;


  }
}

