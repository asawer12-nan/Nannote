import 'package:flutter/material.dart';

import '../features/home/home_screen.dart';



class MainNavigation extends StatefulWidget {


const MainNavigation({super.key});



@override
State<MainNavigation> createState()

=> _MainNavigationState();


}




class _MainNavigationState

extends State<MainNavigation>{



int currentIndex = 0;



final pages = [

const HomeScreen(),

const Center(

child: Text("Notes 📝"),

),

const Center(

child: Text("AI 🤖"),

),

const Center(

child: Text("Files 📂"),

),

const Center(

child: Text("Profile 👤"),

),


];



@override
Widget build(BuildContext context){


return Scaffold(



body:

pages[currentIndex],



bottomNavigationBar:

NavigationBar(



selectedIndex:

currentIndex,



onDestinationSelected:

(index){


setState((){


currentIndex=index;


});


},



destinations:[



NavigationDestination(

icon:

Icon(Icons.home_outlined),

selectedIcon:

Icon(Icons.home),

label:"Home",

),



NavigationDestination(

icon:

Icon(Icons.note_outlined),

selectedIcon:

Icon(Icons.note),

label:"Notes",

),



NavigationDestination(

icon:

Icon(Icons.smart_toy_outlined),

selectedIcon:

Icon(Icons.smart_toy),

label:"AI",

),



NavigationDestination(

icon:

Icon(Icons.folder_outlined),

selectedIcon:

Icon(Icons.folder),

label:"Files",

),



NavigationDestination(

icon:

Icon(Icons.person_outline),

selectedIcon:

Icon(Icons.person),

label:"Profile",

),



],


),



);


}


}
