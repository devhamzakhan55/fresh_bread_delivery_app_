import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'cart_screen.dart';
import 'package:roti_delivery_app/screens/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen.dart';
class homescreen extends StatefulWidget{
  @override
  State<homescreen> createState() => _homescreenState();
}

class _homescreenState extends State<homescreen> {
  int quantity =1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff7f7f7),
      appBar: AppBar(
        title: Text('Bread Delivery',style: TextStyle(fontWeight: FontWeight.bold),),
        actions: [IconButton(onPressed: ()async{
          await FirebaseAuth.instance.signOut();
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => loginscreen(),), ((route) => false));
        }, icon: Icon(Icons.logout))],
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
            children: [
              Icon(Icons.location_on,color: Colors.green,),
              SizedBox(width: 8,),
              Text('Delivery address'),
              ]
            ),
              SizedBox(height: 8,),
              Text('Order fresh and bread at your doorstep',style: TextStyle(color: Colors.grey,fontSize: 14),),
              SizedBox(height: 25,),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                Image.asset('assets/images/pbr.png',height: 120,width: 120,fit: BoxFit.cover,),
                    SizedBox(height: 15,),
                    Text('Warm, Soft Bread',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                    SizedBox(height: 8,),
                    Text('Fresh soft and delicious bread',style: TextStyle(color: Colors.grey,),),
                    SizedBox(height: 15,),
                    Text('Rs,25/bread',style: TextStyle(fontSize: 19,
                        fontWeight: FontWeight.bold,color: Colors.green),),
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(onPressed: (){
                          if(quantity>1){
                            setState(() {
                              quantity--;
                            });
                          }
                        }, icon: Icon(Icons.remove_circle_outline)),
                        Text('$quantity',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                        IconButton(onPressed: (){
                          setState(() {
                            quantity++;
                          });
                        }, icon: Icon(Icons.add_circle_outline)),

                      ],
                    ),
                    SizedBox(height: 15,),
                    SizedBox(width: double.infinity,
                    height: 50,
                      child: ElevatedButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => cartscreen(initialQuantity: quantity),));
                      },
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.green,
                              foregroundColor: Colors.white), child:Text('Order Now',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),) ),
                    )
                  ],
                ),
              )


          ],
        ),

      ),
    );
  }
}