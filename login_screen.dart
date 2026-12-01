import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home_screen.dart';
class loginscreen extends StatefulWidget{
  @override
  State<loginscreen> createState() => _loginscreenState();
}

class _loginscreenState extends State<loginscreen> {


 Future<void> signInWithGoogle()async{
    final GoogleSignInAccount googleUser =await GoogleSignIn.instance.authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final credentail= GoogleAuthProvider.credential(

        idToken: googleAuth.idToken,
      );
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => homescreen(),));
      await FirebaseAuth.instance.signInWithCredential(credentail);


  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffff8ef),
      body: SafeArea(child: Padding(padding: EdgeInsets.all(24),

      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 70,),
            Text('Welcome Back!',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Color(0xff713f12)),),
            SizedBox(height: 12,),
             Text('Enter your phone number to continue',style:
                             TextStyle(fontSize: 30,color:Colors.brown ),),



            SizedBox(height: 40,),
            Text('phone number',style:
            TextStyle(fontSize: 16,fontWeight: FontWeight.w600, ),
            ),
            SizedBox(height: 12,),
            Row(
              children: [
                Container(
                  height: 55,
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.brown.shade200),
                  ),
                  alignment: Alignment.center,
                  child: Text('+92',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold)),

                ),
                SizedBox(width: 10,),
                Expanded(child: TextField(
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: '3xxxxxxxxxx',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),

                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.brown.shade200),

                    )
                  ),
                ))
              ],
            ),
            SizedBox(height: 30,),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: (){},
                  style: ElevatedButton.styleFrom(foregroundColor:
                  Color(0xffd97732),backgroundColor: Colors.white),
                  child: Text('Continue',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)),
            ),
            SizedBox(height: 20,),
            Row(
              children: [
                Expanded(child: Divider(color: Colors.grey,),
                ),
                Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
                child: Text('OR',style: TextStyle(color: Colors.grey),),),
                Expanded(child: Divider(color: Colors.grey,))
              ],
            ),
            SizedBox(height: 20,),
            SizedBox(width: double.infinity,
            height: 55,
              child: OutlinedButton(onPressed: (){signInWithGoogle();}, child: Row(mainAxisAlignment:
              MainAxisAlignment.center,children: [
                FaIcon(FontAwesomeIcons.google,size: 30,),
                SizedBox(width: 10,),

                      Text('Continue with Google')
              ],)),
            )
          ],
        ),
      ),
      ),
      ),
    );
  }
}