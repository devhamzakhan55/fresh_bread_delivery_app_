import 'dart:async';
import 'package:flutter/material.dart';
import 'package:roti_delivery_app/screens/home_screen.dart';
import 'onboardingScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home_screen.dart';



class splashscreen extends StatefulWidget{
  @override
  State<splashscreen> createState() => _splashscreenState();
}

class _splashscreenState extends State<splashscreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3),(){
      final User =FirebaseAuth.instance.currentUser;
      if(User!=null){Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => homescreen(),));

      }else{Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => onbaordingScreen(),));}
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8EF),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.bakery_dining,
            size: 100,
              color: Color(0xffd97732),
            ),
            const SizedBox(height: 20,),
            const Text('Bread Delivery',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Color(0xff713f12)),
            ),
            const SizedBox(height: 10,),
            const Text('Fresh Bread, Delivered to your door',style: TextStyle(fontSize: 14,color: Colors.brown),),
            SizedBox(height: 40,),
            CircularProgressIndicator(
              color: Color(0xffd97732),
            )
          ],
        ),
      ),
    );
  }
}