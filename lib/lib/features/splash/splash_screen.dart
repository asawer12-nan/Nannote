import 'package:flutter/material.dart';

import '../../core/main_navigation.dart';



class SplashScreen extends StatefulWidget {


const SplashScreen({super.key});



@override
State<SplashScreen> createState()

=> _SplashScreenState();


}



class _SplashScreenState

extends State<SplashScreen>{



@override
void initState(){

super.initState();


Future.delayed(

const Duration(seconds:3),

(){

Navigator.pushReplacement(

context,

MaterialPageRoute(

builder:(context)

=> const MainNavigation(),

),

);


},

);


}




@override
Widget build(BuildContext context){


return Scaffold(

backgroundColor:

const Color(0xff7B2CBF),


body:

Center(

child:

Column(

mainAxisAlignment:

MainAxisAlignment.center,


children:[



const Text(

"Nannote",

style:

TextStyle(

color:Colors.white,

fontSize:45,

fontWeight:FontWeight.bold,

),

),



const SizedBox(height:20),



const CircularProgressIndicator(

color:Colors.white,

),



],

),

),


);


}


}
