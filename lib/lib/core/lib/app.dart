import 'package:flutter/material.dart';

import 'core/app_theme.dart';

import 'features/splash/splash_screen.dart';



class NannoteApp extends StatelessWidget {


  const NannoteApp({super.key});


  @override
  Widget build(BuildContext context) {


    return MaterialApp(

      title: "Nannote AI",

      debugShowCheckedModeBanner: false,


      theme: AppTheme.light,


      home: const SplashScreen(),


    );


  }


}
