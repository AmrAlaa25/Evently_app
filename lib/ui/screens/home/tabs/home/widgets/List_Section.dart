import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/providers/home_provider.dart';
import 'package:evently_app/ui/common/widgets/dialog_utils.dart';
import 'package:evently_app/ui/screens/home/tabs/widgets/Event_items.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../models/events.dart';

class ListSection extends StatelessWidget {
  ListSection({super.key});

List<Event>events=[];
  @override
  Widget build(BuildContext context) {
    var homeProvider=Provider.of<HomeProvider>(context);
    return Expanded(
        child:StreamBuilder(
    stream: getEventStream(homeProvider.tabIndex) ,
      builder:(context, snapshot) {
        if(snapshot.connectionState==ConnectionState.waiting){
    return  Center(
      child:CircularProgressIndicator(),
       )  ;
        }else if(snapshot.hasError){
    return Center(
           child:Text(snapshot.error.toString())
      ,);
        }else{
          var eventList=snapshot.data??[];
          if(eventList.isEmpty){
            return Center(child: Text("No Event Found"));
          }
          return ListView.separated(
              itemBuilder: (context, index) => InkWell(
                onTap:() {
                  Navigator.pushNamed(context,AppRoutes.eventDetailsScreen,arguments:eventList[index]);
                } ,
                  child: EventItems(event:eventList[index])) ,
              separatorBuilder:(context, index){
                return SizedBox(height:context.height*0.02);},
              itemCount: eventList.length);
        }


      },
    ));

  }


  //todo using futureBuilder
Future<List<Event>>getEvents(int id)async{
events.clear();
   var data=await FirebaseUtils.getEventFromFireBase(id);
     for(var e in  data){
       events.add(e.data());
     }
return events;
}
  //todo using StreamBuilder
Stream<List<Event>> getEventStream(int id ){
  var collection=FirebaseUtils.getEventCollection();
  Stream<QuerySnapshot<Event>>  stream;
  (id==0)?  stream=collection.snapshots() : stream=collection.where('id',isEqualTo: id).snapshots()   ;
return stream.map((event){
  return event.docs.map((e) =>e.data()).toList();
}
);



}
}
