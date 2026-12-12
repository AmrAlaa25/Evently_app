import 'package:evently_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
typedef OnChanged=void Function(String)?;
typedef Validator=String? Function(String?)?;
class CustomTextField extends StatelessWidget {
final double radius;
final  Color ?bordarColor;
bool ? filled;
Color ?fillColor;
String? hintText;
String? labelText;
TextStyle? hintStyle;
TextStyle? labelStyle;
Widget? prefixIcon;
Widget? suffixIcon;
TextStyle? style;
OnChanged onChanged;
TextEditingController? controller;
bool obscureText;
TextInputType? keyboardType;
String ?obscuringCharacter;
Validator validator;
int? maxLines;
CustomTextField({super.key,this.radius=16,this.bordarColor,this.filled,this.fillColor,this.hintText,this.hintStyle,
  this.labelText,this.labelStyle,this.style,this.prefixIcon,this.suffixIcon,this.controller,this.onChanged,
  this.obscureText=false,this.keyboardType,this.obscuringCharacter,this.validator,this.maxLines});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style:style ,
      controller: controller,
      onChanged:onChanged,
      obscureText:obscureText,
      keyboardType:keyboardType,
      obscuringCharacter:obscuringCharacter??'*',
      validator:validator,
      maxLines:maxLines??1 ,
      decoration:InputDecoration(
        enabledBorder:builtDecorationItem(borderSideColor:Theme.of(context).dividerColor) ,
        focusedBorder:builtDecorationItem(borderSideColor:Theme.of(context).dividerColor)  ,
        errorBorder:builtDecorationItem(borderSideColor:AppColors.redColor)  ,
        focusedErrorBorder:builtDecorationItem(borderSideColor:AppColors.redColor)  ,
        filled: filled,
        fillColor:fillColor,
         hintText:hintText ,
        hintStyle:hintStyle ,
        labelText:labelText ,
        labelStyle:labelStyle ,
        prefixIcon: prefixIcon ,
        suffixIcon:suffixIcon ,
      ),

    ) ;
  }

OutlineInputBorder builtDecorationItem({required Color borderSideColor}){

    return OutlineInputBorder(
      borderRadius:BorderRadius.circular(radius),
      borderSide: BorderSide(
        color: bordarColor??borderSideColor,
        width: 1,
      ),

    );


}


}
