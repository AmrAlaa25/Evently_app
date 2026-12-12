import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
static const String collectionName='Events';
  String eventId;
  int id;
  String title;
  String description;
  String time;
 DateTime eventDate;
  String darkImage;
  String lightImage;
  String eventName;
  List<String>userFav;

 Event({
   this.userFav=const[],
   required this.eventId,
   required this.id,
   required this.title,
   required this.description,
   required this.eventDate,
   required this.darkImage,
   required this.lightImage,
   required this.eventName,
   required this.time


 });

 Event.fromJson(Map<String,dynamic>json):this(
  eventId:json['eventId'],
  title:json['title'],
  description:json['description'] ,
  time: json['time'],
  id: json['id'],
  eventDate:(json['eventDate']as Timestamp).toDate(),
  darkImage:json['darkImage'],
  lightImage:json['lightImage'],
  eventName:json['eventName'],
     userFav: (json['userFav']?.map<String>((e){
           return e.toString();
         }).toList())??[]
 );



 Map<String,dynamic>toJson(){
 return{
   'userFav':userFav,
   'id':id,
   'eventId':eventId,
   'title':title,
   'description':description,
   'eventDate':eventDate,
   'time':time,
   'darkImage':darkImage,
   'lightImage':lightImage,
   'eventName':eventName,
 };
}

}