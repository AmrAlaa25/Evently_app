import 'dart:math';

import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/models/category_model.dart';
import 'package:evently_app/models/events.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/ui/common/widgets/customTextField.dart';
import 'package:evently_app/ui/common/widgets/custom_elevated_button.dart';
import 'package:evently_app/ui/common/widgets/dialog_utils.dart';
import 'package:evently_app/ui/screens/add_events/widgets/custom_Time_Data.dart';
import 'package:evently_app/ui/screens/home/tabs/widgets/category_items.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddEvent extends StatefulWidget {
  AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
List<CategoryModel>eventList=CategoryModel.getCategories();
late final titleControl=TextEditingController(text:title );
late final descriptionControl=TextEditingController(text:description );

int selectedIndex=0;
late AppLanguageProvider languageProvider;
DateTime?selectedDate;
TimeOfDay?selectedTime;
String ?formatDate;
String ?formatTime;
String title='';
String description='';
var formKey=GlobalKey<FormState>();
Event?editingEvent;
bool isEdit=false;

  @override
  Widget build(BuildContext context) {
    final arg=ModalRoute.of(context)!.settings.arguments;

      if(arg is Event&&editingEvent==null){
        editingEvent=arg;
        title=arg.title;
        description=arg.description;
        formatDate=DateFormat('dd/MM/yyyy').format(arg.eventDate);
        formatTime=arg.time;
        selectedIndex=(arg.id-1);
      }

     isEdit=editingEvent!=null;
    var width=context.width;
    var height=context.height;
var local=AppLocalizations.of(context)!;
languageProvider=Provider.of<AppLanguageProvider>(context);
var themeProvider=Provider.of<AppThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
       title:Text(isEdit?local.edit_event:local.add_event,style:Theme.of(context).textTheme.displayLarge,),
        leading:Container(
          margin: EdgeInsetsDirectional.only(
            start: width*0.04,
            top:height*0.01 ,
            bottom: height*0.01,

          ),
          child: IconButton(
              onPressed: (){
                Navigator.pop(context);
              },
              icon:Icon(Icons.arrow_back_ios_new_outlined,color:themeProvider.isDarkMode()?AppColors.whiteColor:AppColors.mainColorLight,)
          ,   style:IconButton.styleFrom(

            backgroundColor:Theme.of(context).highlightColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(
                color:Theme.of(context).dividerColor,
                width: 2,

              )
            )


          ) ,


          ),
        ) ,

      ),
      body:SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: width*0.04 ,
          vertical:height*0.01),
          child: Form(
            key:formKey,
            child: Column(
              crossAxisAlignment:CrossAxisAlignment.stretch,
              spacing: height*0.02,
               children: [
                 Container(
              height: height*0.25,
              decoration:BoxDecoration(
                 image:DecorationImage(
                     fit:BoxFit.fill ,
                     image: AssetImage(eventList[selectedIndex].getImage(themeProvider.isDarkMode()))),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                         width: 2,
                         color:Theme.of(context).dividerColor,

                ),
               ) ,
            ),
                _builtItemList(),
                 Text(local.title,style:themeProvider.isDarkMode()?AppStyle.medium16White: AppStyle.medium16black,),
                CustomTextField(
                  controller:titleControl,
                  hintText:local.event_title,
                  hintStyle: Theme.of(context).textTheme.bodySmall,
                  onChanged: (text) {
                    title=text;

                  } ,
                  validator:(text){
                    if(text==null||text.trim().isEmpty){
                      return 'Please Enter Event Title';
                    }
                    return null;
                  },
                ),
                Text(local.description,style:themeProvider.isDarkMode()?AppStyle.medium16White: AppStyle.medium16black,),
                CustomTextField(
                 controller:descriptionControl ,
                  hintText:'${local.event_description}....',
                  hintStyle: Theme.of(context).textTheme.bodySmall,
                  maxLines:3 ,
                  onChanged:(text) {
                    description=text;
                  } ,
                  validator:(text) {
                    if(text==null||text.trim().isEmpty){
                      return'please Enter Event Description.';
                    }
                    return null;
                  } ,
                ),
                CustomTimeOrData(icon:Icons.date_range_outlined, eventDateOrTime:local.event_date,
                    chooseDateOrTime:isEdit?formatDate!:(selectedDate==null)?local.choose_date: formatDate!
                     ,
                    onPressed: chooseDate),
                CustomTimeOrData(icon:Icons.watch_later_outlined, eventDateOrTime:local.event_time,
                    chooseDateOrTime:isEdit?formatTime!:(selectedTime==null)?local.choose_time:formatTime!,

                    onPressed: chooseTime),
                CustomElevatedButton(
                  verticalPadding:height*0.01,
                  onPressed: addEvent
                  , child: Text(isEdit?local.update_event:local.add_event,style:AppStyle.medium20White,),)
              ],

            ),
          ),
        ),
      ),
    );
  }

Widget _builtItemList(){
   return  SizedBox(
     height:context.height*0.06,
     child:ListView.separated(
         scrollDirection: Axis.horizontal,
         itemBuilder:(context, index) {
            return InkWell(
                onTap:() {
                  selectedIndex=index;
                  setState(() {

                  });
                } ,

                child: CategoryItems(isSelected:selectedIndex==index
                    , category:eventList[index])) ;
         } ,
         separatorBuilder:(context, index) => SizedBox(width: context.width*0.02,),
         itemCount: eventList.length) ,


   ) ;

}




void addEvent()async{
    if(formKey.currentState?.validate()==true){
    // todo add event to data base
  try{
DialogUtils.showLoading(context: context, message:'Add Loading..');
    if(isEdit){
editingEvent!.id=eventList[selectedIndex].id;
editingEvent!.title=title;
editingEvent!.description=description;
editingEvent!.eventDate=selectedDate!;
editingEvent!.time=formatTime!;
editingEvent!.darkImage=eventList[selectedIndex].imageDark;
editingEvent!.lightImage=eventList[selectedIndex].imageLight;
editingEvent!.eventName=eventList[selectedIndex].getName(languageProvider.appLanguage);
await updateEvent(editingEvent!);
    }
    else{
    await  FirebaseUtils.addEventInFireBase(event:Event(
      id:eventList[selectedIndex].id ,
          title:title,
          description:description,
          eventDate:selectedDate!,
          darkImage:eventList[selectedIndex].imageDark,
          lightImage:eventList[selectedIndex].imageLight,
          eventName:eventList[selectedIndex].getName(languageProvider.appLanguage),
          time:formatTime??'',
          eventId: ''
      ),
  );

    }

  }catch(e){
    DialogUtils.showMessage(context: context, message: e.toString());
  }
DialogUtils.hideLoading(context: context);
  Navigator.pop(context);
    }
}
  void chooseDate()async{
   var chooseDate=await showDatePicker(
       context: context,
       firstDate:DateTime.now(),
       lastDate: DateTime.now().add(Duration(days: 365)),
    locale:Locale(languageProvider.appLanguage),



   );
   if(chooseDate!=null){
selectedDate=chooseDate;
formatDate=DateFormat('dd/MM/yyyy',languageProvider.appLanguage).format(selectedDate!);
   }
setState(() {

});

  }
  void chooseTime()async{
   var  chooseTime=await showTimePicker(
       context: context, initialTime: TimeOfDay.now());
   if(chooseTime!=null){
    selectedTime=chooseTime;
   }
    formatTime=selectedTime!.format(context);
    setState(() {

    });


  }


  //todo Update
Future<void> updateEvent(Event event)async{
   var collection=FirebaseUtils.getEventCollection();
      await collection.doc(event.eventId).update(event.toJson());
}









}
