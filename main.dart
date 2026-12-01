import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'screens/home_screen.dart';
 Future<void> main ()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  await GoogleSignIn.instance.initialize();
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: splashscreen()
    );
  }
}