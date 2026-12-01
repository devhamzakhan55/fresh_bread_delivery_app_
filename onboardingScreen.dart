import 'package:flutter/material.dart';
import 'login_screen.dart';
class onbaordingScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
backgroundColor: Color(0xfffff8Ef),
      body: SafeArea(child: Padding(padding: EdgeInsets.all(24),
      child: Column(
        children: [
          SizedBox(height: 30,),
          SizedBox(
            height: 280,
            width: double.infinity,
            child: Transform.flip(
              flipX: true,
              child: Image.asset('assets/images/dboy.png',fit: BoxFit.contain,),
            ),
          ),
          SizedBox(height: 35,),
          Text('Fresh Bread at your Door',textAlign: TextAlign.center,style:
          TextStyle(fontSize: 26,fontWeight: FontWeight.bold,color: Color(0xff713f12),),),
          SizedBox(height: 15,),
          Text('Order fresh bread and get it delivered to your home',
          textAlign: TextAlign.center,style: TextStyle(fontSize: 16,color: Colors.brown),
          ),
          Spacer(),
          SizedBox(width: double.infinity,
          height: 55,
          child: ElevatedButton(onPressed: (){


          },style:  ElevatedButton.styleFrom(backgroundColor: Color(0xffd97732),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),)),

          child: InkWell(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context) => loginscreen(),));},
              child: Text('get Started',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),)),),
          ),
          SizedBox(height: 15,)

        ],

      ),)),

    );
  }
}
