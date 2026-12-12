import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/models/events.dart';
import 'package:evently_app/models/myUser.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class FirebaseUtils {

  static CollectionReference<MyUser> getUserCollection(){

    return FirebaseFirestore.instance.collection(MyUser.collectionName)
        .withConverter<MyUser>(
        fromFirestore:(snapshot, options) => MyUser.fromJson(snapshot.data()!),
        toFirestore:(user, options) =>user.toJson() );


  }

  static CollectionReference<Event>  getEventCollection(){
  return FirebaseFirestore.instance.collection(Event.collectionName).
  withConverter<Event>(
    fromFirestore: (snapshot, options) => Event.fromJson(snapshot.data()!)
    , toFirestore: (event, options) => event.toJson());
  }





  static Future<void>  addUsersInFireBase(MyUser myUser){
    CollectionReference<MyUser> collectionRef=getUserCollection();
    DocumentReference<MyUser> documentRef=collectionRef.doc(myUser.id);
    return documentRef.set(myUser);
   }
static Future<MyUser?>getUserFromFirebase(String uId)async{
  DocumentSnapshot<MyUser> doc=await getUserCollection().doc(uId).get();
return doc.data();

}


static Future<void>  addEventInFireBase( {required Event event}){
  CollectionReference<Event> collectionRef=getEventCollection();
  var docRef=collectionRef.doc();
  event.eventId=docRef.id;
  return docRef.set(event);

}
static Future<List<QueryDocumentSnapshot<Event>>> getEventFromFireBase( int id )async{
  CollectionReference<Event> collection=getEventCollection();
  QuerySnapshot<Event>  data;
  (id==0)?data=await collection.get():data=await collection.where('id',isEqualTo: id).get();
    return data.docs;
}


}