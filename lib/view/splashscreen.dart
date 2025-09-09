import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';

import 'home.dart';

class MySplashScreen extends StatefulWidget {
  const MySplashScreen({super.key});

  @override
  State<MySplashScreen> createState() => _MySplashScreenState();
}

class _MySplashScreenState extends State<MySplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 2),()
    {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => HomeScreen())
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset("images/splash_pic.jpg",
            fit: BoxFit.cover,
            height: MediaQuery.sizeOf(context).height/1.3,),
          SizedBox(height: 20,),
          Text('TOP HEADLINES',style: GoogleFonts.anton(letterSpacing: 4,fontWeight: FontWeight.bold)),
          SizedBox(height: 20,),
          SpinKitChasingDots(
            color: Colors.grey.shade600,
            size: 50,
          )
        ],
      ),
    );
  }
}