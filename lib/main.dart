import 'package:evently_app/core/utils/app_Themes.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:evently_app/ui/screens/add_events/addEvent.dart';
import 'package:evently_app/ui/screens/auth/forgetPass_screen.dart';
import 'package:evently_app/ui/screens/auth/login_screen.dart';
import 'package:evently_app/ui/screens/auth/register_screen.dart';
import 'package:evently_app/ui/screens/event_details/event_details.dart';
import 'package:evently_app/ui/screens/home/home_Screen.dart';
import 'package:evently_app/ui/screens/introduction/introductionScreen.dart';
import 'package:evently_app/ui/screens/introduction/onboard_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

void main()async{
WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await GoogleSignIn.instance.initialize();
  runApp( MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppLanguageProvider(),)
   ,ChangeNotifierProvider(create: (context) => AppThemeProvider(),)     
   ,ChangeNotifierProvider(create: (context) => UserProvider(),)
      ],
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  Widget build(BuildContext context) {
    var languageProvider=Provider.of<AppLanguageProvider>(context);
    var themeProvider=Provider.of<AppThemeProvider>(context);
   return MaterialApp(
     debugShowCheckedModeBanner: false,
    locale: Locale(languageProvider.appLanguage),
     localizationsDelegates: [
       AppLocalizations.delegate,
       ...GlobalMaterialLocalizations.delegates,
     ],
     supportedLocales: AppLocalizations.supportedLocales,
theme:AppTheme.lightTheme ,
darkTheme: AppTheme.darkTheme,
themeMode: themeProvider.appTheme,
initialRoute:AppRoutes.onboardScreen,
   routes:{
     AppRoutes.loginScreen:(context)=>LoginScreen(),
     AppRoutes.forgetPassScreen:(context)=>ForgetPassword(),
     AppRoutes.registerScreen:(context)=>RegisterScreen(),
     AppRoutes.homeScreen:(context)=>HomeScreen(),
     AppRoutes.addEventScreen:(context)=>AddEvent(),
     AppRoutes.eventDetailsScreen:(context)=>EventDetails(),
     AppRoutes.onboardScreen:(context)=>OnboardScreen(),
     AppRoutes.introScreen:(context) => Introduction_Screen()

   },

   );




  }



}