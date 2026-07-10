import 'package:flutter/material.dart';



class HomeScreen extends StatelessWidget {


const HomeScreen({super.key});



@override
Widget build(BuildContext context){


return Scaffold(



appBar:

AppBar(

title:

const Text(

"Nannote AI"

),


backgroundColor:

const Color(0xff7B2CBF),


),



body:

Padding(

padding:

const EdgeInsets.all(20),


child:

Column(

crossAxisAlignment:

CrossAxisAlignment.start,


children:[



const Text(

"Welcome to Nannote 👋",

style:

TextStyle(

fontSize:28,

fontWeight:

FontWeight.bold,

),

),



const SizedBox(height:10),



const Text(

"Your AI workspace for learning, studying and productivity",

style:

TextStyle(

fontSize:16,

),

),



const SizedBox(height:30),



Expanded(

child:

GridView.count(

crossAxisCount:2,


crossAxisSpacing:15,

mainAxisSpacing:15,


children:[



_buildCard(

Icons.smart_toy,

"AI Tutor",

),



_buildCard(

Icons.note,

"Notes",

),



_buildCard(

Icons.folder,

"Files",

),



_buildCard(

Icons.calendar_month,

"Planner",

),



_buildCard(

Icons.quiz,

"Quiz",

),



_buildCard(

Icons.dashboard,

"Dashboard",

),



],


),

),



],


),


),


);



}



Widget _buildCard(

IconData icon,

String title,

){


return Card(

elevation:4,


child:

Column(

mainAxisAlignment:

MainAxisAlignment.center,


children:[


Icon(

icon,

size:40,

color:

const Color(0xff7B2CBF),

),


const SizedBox(height:10),


Text(

title,

style:

const TextStyle(

fontSize:17,

fontWeight:

FontWeight.bold,

),

),


],


),


);


}



}
