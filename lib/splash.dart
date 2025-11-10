import 'package:flutter/material.dart';
import 'package:quote_generator/screens/homePage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void nextScreen()async{
   await Future.delayed(Duration(seconds: 4),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Homepage()));
    });
  }
  @override
  void initState() {
    nextScreen();
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   backgroundColor:  Colors.white,
      body: Center(
        child: Image.asset("assets/kg.gif",width: 150,height: 150,),
      ),
    );
  }
}
