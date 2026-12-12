
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
   final VoidCallback onPressed;
   final Widget child;
   final double  borderRadius;
   final Color ? borderColor;
   final Color ? backGroundColor;
   final double ? verticalPadding;
   CustomElevatedButton({super.key, required this.onPressed ,required this.child,this.borderRadius=16,
       this.borderColor,this.backGroundColor,this.verticalPadding });



  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor:backGroundColor??Theme.of(context).primaryColor,
        padding:EdgeInsets.symmetric(vertical:verticalPadding ??0),
        shape:RoundedRectangleBorder(
          borderRadius:BorderRadiusGeometry.circular( borderRadius),
          side: BorderSide(
              width:1,
            color: borderColor??Colors.transparent,
          )


        )




      ),
      child: child ,



    );
  }
}
