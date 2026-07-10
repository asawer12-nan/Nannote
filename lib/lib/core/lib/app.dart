import 'package:flutter/material.dart';
import 'core/app_theme.dart';

class NannoteApp extends StatelessWidget {

  const NannoteApp({super.key});


  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      title: "Nannote AI",

      debugShowCheckedModeBanner: false,

      theme: AppTheme.light,

      home: const Scaffold(

        body: Center(

          child: Text(
            "Nannote AI 🚀",
            style: TextStyle(
              fontSize: 30,
            ),
          ),

        ),

      ),

    );

  }

}
