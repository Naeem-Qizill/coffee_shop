import 'package:flutter/material.dart';

import '../common_widgets/my_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                Image.asset(
                  'assets/splash.png',
                  height: MediaQuery.of(context).size.height * .67,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(24),
            height: MediaQuery.of(context).size.height * .43,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, Color(0xff050505)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [
                  0.0,
                  0.24,
                ]
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  spacing: 8,
                  children: [
                    Text('Fall in Love with Coffee in Blissful Delight!',style: TextStyle(color: Colors.white,fontSize: 32,fontWeight: FontWeight.w500,),textAlign: TextAlign.center,),
                    Text('Welcome to our cozy coffee corner, where every cup is a delightful for you.',style: TextStyle(color: Color(0xffA2A2A2),fontSize: 14,),textAlign: TextAlign.center,),
                  ],
                ),
                MyButton(buttonText: 'GetStarted',),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


