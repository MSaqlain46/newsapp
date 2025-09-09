import 'package:flutter/material.dart';
import 'package:second/view/splashscreen.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget{
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // var size=2.0;
  // var height= 2.0;
  // void increaseHeight(){
  //   setState(() {
  //     height++;
  //   });
  // }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        home: MySplashScreen()

    );
  }
}















