import 'package:dots_indicator/dots_indicator.dart';
import 'package:evently_app/core/utils/app_Style.dart';
import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/ui/common/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:provider/provider.dart';

class Introduction_Screen extends StatefulWidget {
   Introduction_Screen({super.key});

  @override
  State<Introduction_Screen> createState() => _Introduction_ScreenState();
}

class _Introduction_ScreenState extends State<Introduction_Screen> {
int currentIndex=0;

var introKey=GlobalKey<IntroductionScreenState>();

  late AppThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
     themeProvider=Provider.of<AppThemeProvider>(context);
    return Scaffold(
      body:SafeArea(
        child: IntroductionScreen(
          key: introKey,
freeze: true,

          globalHeader:Row(
            children: [
              currentIndex==0? Container() :_builtBackButton(context),
              Expanded(child: Center(child: Image.asset(themeProvider.isDarkMode()?AppAssets.logo2Dark:AppAssets.logo2light))),
              currentIndex==2?Container() : _builtSkipButton(context)

            ],


          ) ,
          dotsDecorator:DotsDecorator(
            activeSize:Size.zero,
            size:Size.zero

          ) ,
          globalBackgroundColor:themeProvider.isDarkMode()?AppColors.bg_dark:AppColors.bg_light ,
          onChange:(index) {
            currentIndex=index;
            setState(() {
            });
          } ,
          pages: [
            PageViewModel(
            title: '',
              bodyWidget:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height:height*0.4,
                    width: width*0.9,
                    child:Image.asset(themeProvider.isDarkMode()?AppAssets.onBoardingImg2Dark:AppAssets.onBoardingImg2light),
                  ),
             Center(
               child: DotsIndicator(dotsCount:3,
               position:currentIndex.toDouble(),
                 decorator:DotsDecorator(
                   size: Size(8, 8),
                   activeSize:Size(32, 8),
                   activeColor: Theme.of(context).primaryColor,
                   activeShape:RoundedRectangleBorder(
                     borderRadius:BorderRadius.circular(8),
                   )
                 ) ,
               ),
             )
            ,Text('Find Events That Inspire You',style:Theme.of(context).textTheme.headlineLarge ,),
                  Text('Dive into a world of events crafted to fit your unique interests. Whether you are into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.',style:themeProvider.isDarkMode()?AppStyle.regular16grayDark:AppStyle.regular16grayLight ,),

                ],
              )
            ),
            PageViewModel(
                title: '',
                bodyWidget:Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height:height*0.4,
                      width: width*0.9,
                      child:Image.asset(themeProvider.isDarkMode()?AppAssets.onBoardingImg3Dark:AppAssets.onBoardingImg3light),
                    ),
                    Center(
                      child: DotsIndicator(dotsCount:3,
                        position:currentIndex.toDouble(),
                        decorator:DotsDecorator(
                            size: Size(8, 8),
                            activeSize:Size(32, 8),
                            activeColor: Theme.of(context).primaryColor,
                            activeShape:RoundedRectangleBorder(
                              borderRadius:BorderRadius.circular(8),
                            )
                        ) ,
                      ),
                    )

                    ,Text('Effortless Event Planning',style:Theme.of(context).textTheme.headlineLarge ,),
                    Text('Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.',style:themeProvider.isDarkMode()?AppStyle.regular16grayDark:AppStyle.regular16grayLight ,),

                  ],
                )
            ),

            PageViewModel(
            title: '',
              bodyWidget:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height:height*0.4,
                    width: width*0.9,
                    child:Image.asset(themeProvider.isDarkMode()?AppAssets.onBoardingImg4Dark:AppAssets.onBoardingImg4light),
                  ),
                  Center(
                    child: DotsIndicator(dotsCount:3,
                      position:currentIndex.toDouble(),
                      decorator:DotsDecorator(
                          size: Size(8, 8),
                          activeSize:Size(20, 8),
                          activeColor: Theme.of(context).primaryColor,
                          activeShape:RoundedRectangleBorder(
                            borderRadius:BorderRadius.circular(8),
                          )
                      ) ,
                    ),
                  )
                 , Text('Connect with Friends & Share Moments',style:Theme.of(context).textTheme.headlineLarge ,),
                  Text('Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.',style:themeProvider.isDarkMode()?AppStyle.regular16grayDark:AppStyle.regular16grayLight ,),

                ],
              )
            ),
          ],
          globalFooter: Padding(

            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width:double.infinity ,
              child: CustomElevatedButton(
                  verticalPadding:height*0.012
                  ,onPressed: (){
                    if(currentIndex==2){
                      Navigator.pushReplacementNamed(context, AppRoutes.loginScreen);
                    }else{

                      introKey.currentState?.animateScroll(currentIndex+1);
                    }

              }, child:Text( (currentIndex==2)?'Get started':'Next',
                style:AppStyle.medium20White ,
              )),
            ),
          ),

          next: null,
          done: null,
          showBackButton: false,
          showDoneButton: false,
            showNextButton: false,
          dotsFlex: 0,
          controlsPadding:EdgeInsets.zero,
        ),
      ) ,

    );
  }

   Widget _builtBackButton(BuildContext context){

     return Container(
       margin:EdgeInsetsDirectional.only(
         start:context.height*0.01
       ) ,
       child:IconButton(onPressed: (){
         introKey.currentState?.animateScroll(currentIndex-1);

       }, icon:Icon(Icons.arrow_back_ios_new_outlined),
         color:themeProvider.isDarkMode()?AppColors.whiteColor:AppColors.mainColorLight,

         style:IconButton.styleFrom(
             backgroundColor:Theme.of(context).highlightColor,
             shape:RoundedRectangleBorder(
                 borderRadius:BorderRadius.circular(8)
                 ,side:BorderSide(
                 color: Theme.of(context).dividerColor,
                 width: 2

             )
             )


         ) ,
       ) ,
     );

   }

   Widget _builtSkipButton(BuildContext context){

     return Container(
       height:context.height*0.045,
       decoration:BoxDecoration(
         borderRadius: BorderRadius.circular(8),
         color:Theme.of(context).highlightColor ,
         border:Border.all(
           color:Theme.of(context).dividerColor,
           width: 2
         )
       ) ,
       margin:EdgeInsetsDirectional.only(
         end:context.height*0.02
       ) ,
       child:TextButton(onPressed: (){
         Navigator.pushReplacementNamed(context,AppRoutes.loginScreen);
       }, child:Text('Skip',style:themeProvider.isDarkMode()?AppStyle.semi14White:AppStyle.semi14mainLight,),
       ),
     );

   }
}


