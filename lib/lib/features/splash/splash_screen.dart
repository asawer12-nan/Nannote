import 'package:flutter/material.dart';


class SplashScreen extends StatelessWidget {

  const SplashScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xff7B2CBF),

      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const Text(

              "Nannote",

              style: TextStyle(

                color: Colors.white,

                fontSize: 45,

                fontWeight: FontWeight.bold,

              ),

            ),


            const SizedBox(height:20),


            const Text(

              "AI Workspace for Learning & Productivity",

              textAlign: TextAlign.center,

              style: TextStyle(

                color: Colors.white,

                fontSize: 16,

              ),

            ),

          ],

        ),

      ),

    );

  }

}
