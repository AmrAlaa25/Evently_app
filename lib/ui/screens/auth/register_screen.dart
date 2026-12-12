import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_size.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/models/myUser.dart';
import 'package:evently_app/providers/Theme_provider.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:evently_app/ui/common/widgets/customTextField.dart';
import 'package:evently_app/ui/common/widgets/custom_elevated_button.dart';
import 'package:evently_app/ui/common/widgets/dialog_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/app_routes.dart';


class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  var emailController=TextEditingController(text:'mohamed@route.com' );
  var passwordController=TextEditingController(text:'1234567');
  var confirmPasswordController=TextEditingController(text:'1234567' );
  var nameController=TextEditingController(text:'mohamed 1' );
  final formKey= GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var width =context.width;
    var height=context.height;
    var languageProvider=Provider.of<AppLanguageProvider>(context);
    var themeProvider=Provider.of<AppThemeProvider>(context);
    return Scaffold(
      body:SafeArea(child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal:width*0.03 ),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment:CrossAxisAlignment.stretch ,
              spacing:height*0.02,
              children: [
                Image.asset(themeProvider.isDarkMode()?AppAssets.logo2Dark:
                AppAssets.logo2light),
                Text(AppLocalizations.of(context)!.create_your_account,
                  style:Theme.of(context).textTheme.titleLarge ,),
                CustomTextField(
                  filled:true,
                  fillColor:Theme.of(context).highlightColor,
                  prefixIcon:Icon(Icons.person_outline_rounded,size:25,color:AppColors.disableColor,),
                  hintText:AppLocalizations.of(context)!.please_enter_name,
                  hintStyle:Theme.of(context).textTheme.bodySmall ,
                  keyboardType:TextInputType.text ,
                  controller: nameController,
                  validator:(text){
                   if(text==null||text.trim().isEmpty){
                     return "Please enter name";
                   }
                   return null;

                  } ,


                ),
                CustomTextField(
                  filled:true,
                  fillColor:Theme.of(context).highlightColor,
                  prefixIcon:Icon(Icons.email_outlined,size:25,color:AppColors.disableColor,),
                  hintText:AppLocalizations.of(context)!.please_enter_email,
                  hintStyle:Theme.of(context).textTheme.bodySmall ,
                  keyboardType:TextInputType.emailAddress,
                  controller:emailController,
                  validator:(text) {
                    if(text==null||text.trim().isEmpty){
                      return "Please enter  email";
                    }
                    final bool emailValid =
                    RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                        .hasMatch(text);
                    if(!emailValid){

                      return "Please enter valid email";

                    }

                    return null;
                  } ,

                ),
                CustomTextField(
                  filled:true,
                  fillColor:Theme.of(context).highlightColor,
                  prefixIcon:Icon(Icons.lock_outline_rounded,size:25,color:AppColors.disableColor,),
                  suffixIcon:Icon(Icons.visibility_off_outlined,size:25,color:AppColors.disableColor,),
                  hintText:AppLocalizations.of(context)!.please_enter_password,
                  hintStyle:Theme.of(context).textTheme.bodySmall ,
                  keyboardType:TextInputType.visiblePassword ,
                  controller: passwordController,
                  validator:(text){
                    if(text==null||text.trim().isEmpty){
                      return"please enter password.";
                    }
                    if(text.length<6){
                      return"Password sould be at least 6 character.";
                    }
                    return null;

                  } ,
                  obscureText:true ,

                ),
                CustomTextField(
                  filled:true,
                  fillColor:Theme.of(context).highlightColor,
                  prefixIcon:Icon(Icons.lock_outline_rounded,size:25,color:AppColors.disableColor,),
                  suffixIcon:Icon(Icons.visibility_off_outlined,size:25,color:AppColors.disableColor,),
                  hintText:AppLocalizations.of(context)!.please_enter_rePassword,
                  hintStyle:Theme.of(context).textTheme.bodySmall ,
                  keyboardType:TextInputType.visiblePassword ,
                  controller: confirmPasswordController,
                  validator:(text){
                    if(text==null||text.trim().isEmpty){
                      return"Please enter Re_Password";
                    }
                    if(text!=passwordController.text){
                      return"Re_Password doesn't  match password";
                    }
                    return null;

                  } ,
                  obscureText:true ,

                ),
                SizedBox(height:height*0.01,),
                CustomElevatedButton(
                  verticalPadding: height*0.01,
                  onPressed: () {
               signUp(context:context );
                  },
                  child:
                  Text(AppLocalizations.of(context)!.sign_up,style:Theme.of(context).textTheme.labelLarge,)

                  ,),
                Row(
                  mainAxisAlignment:MainAxisAlignment.center ,
                  children: [
                    Text(AppLocalizations.of(context)!.already_have_account,style:Theme.of(context).textTheme.bodySmall,),
                    TextButton(onPressed: (){
                      Navigator.pop(context);
                    },
                        child: Text(AppLocalizations.of(context)!.login,style:Theme.of(context).textTheme.titleMedium?.copyWith(
                          decoration:TextDecoration.underline,
                          decorationColor:Theme.of(context).primaryColor,
                            decorationThickness: 2

                        ) ,)
                    ),


                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        indent:width*0.04,
                        endIndent: width*0.04,
                        thickness:2,
                        color:Theme.of(context).dividerColor,
                      ),
                    ),
                    Text(AppLocalizations.of(context)!.or,style:Theme.of(context).textTheme.displayMedium,),
                    Expanded(
                      child: Divider(
                        thickness:2,
                        color:Theme.of(context).dividerColor,
                        indent:width*0.04,
                        endIndent: width*0.04,

                      ),
                    ),


                  ],
                ),
                SizedBox(height:height*0.01,),
                CustomElevatedButton(
                    borderColor:Theme.of(context).dividerColor,
                    backGroundColor: Theme.of(context).highlightColor,
                    verticalPadding: height*0.02,
                    onPressed: ()async{
                     try{
                       var credential=await signInWithGoogle();
                       var user=credential.user;
                       if(user==null){
                         return;
                       }
                       DialogUtils.showLoading(context: context, message:'Loading....');
                       var myUser=MyUser(id:user.uid, name:user.displayName??'', email: user.email??'');
                       if(credential.additionalUserInfo!.isNewUser){
                         FirebaseUtils.addUsersInFireBase(myUser);
                         var userProvider=Provider.of<UserProvider>(context,listen:false );
                         userProvider.updateUser(myUser);
                       }
                       DialogUtils.hideLoading(context: context);
                       DialogUtils.showMessage(context: context,
                         message:'Successfully',
                         title:'Successes',
                         posAction:'ok', onPosAction:() {
                           Navigator.of(context).pushReplacementNamed(AppRoutes.homeScreen);
                         } ,    );

                     }catch(e){
                       DialogUtils.showMessage(context: context,
                         message:e.toString(),
                         title:'Error',
                         posAction:'ok',
                             );

                     }

                    },
                    child:Row(
                      spacing: width*0.04,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppAssets.googleIcon),
                        Text(AppLocalizations.of(context)!.sign_up_with_google,style:Theme.of(context).textTheme.titleSmall ,)
                      ],

                    )



                )

              ],

            ),
          ),
        ),
      )) ,

    );
  }
void signUp({required BuildContext context})async{

   if(formKey.currentState?.validate()==true){
//todo register
     try {
       DialogUtils.showLoading(context: context, message:'Waiting.....');
      //todo Sign firebaseAuth
       final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
         email: emailController.text,
         password: passwordController.text,
       );
       //todo add inFireBaseStore
       MyUser myUser=MyUser(
           id:credential.user?.uid??'',
           name: nameController.text,
           email: emailController.text);
       var userProvider=Provider.of<UserProvider>(context,listen:false );
       userProvider.updateUser(myUser);
await FirebaseUtils.addUsersInFireBase(myUser);
       DialogUtils.hideLoading(context: context);
       DialogUtils.showMessage(context: context, message: 'register successfully',
         title:'Successes' ,
         posAction:'ok',
         onPosAction:(){
           Navigator.of(context).pushReplacementNamed(AppRoutes.homeScreen);

         } ,
       );
      // Navigator.pushReplacementNamed(context, AppRoutes.homeScreen);
     } on FirebaseAuthException catch (e) {
       if (e.code == 'weak-password') {
         DialogUtils.hideLoading(context: context);
         DialogUtils.showMessage(context: context, message: 'The password provided is too weak.',
           title:'Error' ,
           posAction:'ok',
         );
       } else if (e.code == 'email-already-in-use') {
         DialogUtils.hideLoading(context: context);
         DialogUtils.showMessage(context: context, message: 'The account already exists for that email.', title:'Error' ,
           posAction:'ok',);
       }else if (e.code == 'network-request-failed') {
         DialogUtils.hideLoading(context: context);
         DialogUtils.showMessage(context: context, message: 'No Internet connection.', title:'Error' ,
           posAction:'ok',);

       }
     } catch (e) {
       DialogUtils.hideLoading(context: context);
       DialogUtils.showMessage(context: context, message: e.toString(), title:'Error' ,
         posAction:'ok',);
     }


   }



}


  Future<UserCredential> signInWithGoogle() async {
    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn.instance.authenticate();

    // Obtain the auth details from the request
    final GoogleSignInAuthentication googleAuth = googleUser!.authentication;

    // Create a new credential
    final credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);

    // Once signed in, return the UserCredential
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

}
