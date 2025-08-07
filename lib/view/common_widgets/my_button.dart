import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String buttonText;
  final TextStyle buttonTextStyle;
  final Color? buttonColor;
  const MyButton({
    super.key, required this.buttonText, this.buttonTextStyle =  const TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w500,), this.buttonColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
          color: buttonColor ?? Color(0xffC67C4E),
          borderRadius: BorderRadius.circular(16)
      ),
      child: Center(
        child: Text(buttonText,style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w500,),),
      ),
    );
  }
}