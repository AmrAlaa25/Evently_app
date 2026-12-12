import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/ui/common/widgets/dialog_utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/app_colors.dart';
import '../../../models/events.dart';

class EventDetails extends StatelessWidget {
  const EventDetails({super.key});

  @override
  Widget build(BuildContext context) {
    var event=ModalRoute.of(context)!.settings.arguments as Event;
    var eventId=event.eventId;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var height = context.height;
    var width = context.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.event_details,
          style: Theme.of(context).textTheme.displayLarge,
        ),
        leading: Container(
          margin: EdgeInsetsDirectional.only(
            top: height * 0.01,
            bottom: height * 0.01,
            start: width * 0.04,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).highlightColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Theme.of(context).dividerColor, width: 2),
          ),

          child: IconButton(
            onPressed: () {
              //todo  back to home
               Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back_ios_new_outlined,
              color: themeProvider.isDarkMode()
                  ? AppColors.whiteColor
                  : AppColors.mainColorLight,
              size: 22,
            ),
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context,AppRoutes.addEventScreen,arguments:event);
              },
            color: Theme.of(context).highlightColor,
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).highlightColor,
              shape: RoundedRectangleBorder(
                 borderRadius: BorderRadius.circular(8),
                side: BorderSide(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),
            ),
            icon: Icon(
              Icons.edit_outlined,
              color: Theme.of(context).primaryColor,
            ),
          ),
          IconButton(
            onPressed: () {
              DialogUtils.showMessage(context: context, message:'Delete event?',title:'Warning',
                  posAction:'ok',
                   onPosAction:() {
                     deleteEvent(eventId);
                      Navigator.pop(context);
                   }   ,
                  negAction:'cancel',
              );
            },
            color: Theme.of(context).highlightColor,
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).highlightColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),
            ),
            icon: Icon(Icons.delete_outlined, color: AppColors.redColor),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02,
        ),
        child: Column(
          spacing: height * 0.02,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: height * 0.23,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(themeProvider.isDarkMode()?event.darkImage:event.lightImage),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),
            ),
            Text(
              event.title,
              style: Theme.of(context).textTheme.displayLarge,
            ),
            Container(
              height: height * 0.1,
              decoration: BoxDecoration(
                color: Theme.of(context).highlightColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),
              child: Row(
                spacing: width * 0.04,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.02,
                      vertical: height * 0.01,
                    ),

                    margin: EdgeInsets.symmetric(horizontal: width * 0.04),
                    decoration: BoxDecoration(
                      color: Theme.of(context).highlightColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Theme.of(context).dividerColor,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.calendar_month_outlined,
                      color: Theme.of(context).primaryColor,
                      size: 30,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: height * 0.012),
                    child: Column(
                      children: [
                        Text(
                             DateFormat('dd  MMM').format( event.eventDate),
                          style: themeProvider.isDarkMode()
                              ? AppStyle.medium16mainDark
                              : AppStyle.medium16black,
                        ),
                        SizedBox(height: height * 0.009),
                        Text(
                          event.time,
                          style: themeProvider.isDarkMode()
                              ? AppStyle.medium16White.copyWith(
                                  color: AppColors.secTextColorDark,
                                )
                              : AppStyle.medium16black.copyWith(
                                  color: AppColors.secTextColorLight,
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Text(
              'Description',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            Container(
              padding: EdgeInsets.all(16),
              height: height *0.25,
              width:double.infinity ,
              decoration: BoxDecoration(
                color: Theme.of(context).highlightColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),
              child: Text( event.description,
                  style: themeProvider.isDarkMode()
                      ? AppStyle.medium14black.copyWith(
                    color:AppColors.secTextColorDark
                  )
                      : AppStyle.medium14black ,),
            ),



          ],
        ),
      ),
    );
  }

 void deleteEvent(String eventId)async{
   var collection=FirebaseUtils.getEventCollection();
   await collection.doc(eventId).delete();

 }



}
