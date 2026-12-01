import 'package:flutter/material.dart';
import 'address_screen.dart';
class cartscreen extends StatefulWidget{
  final int initialQuantity;
  cartscreen({
    required this.initialQuantity
});
  @override
  State<cartscreen> createState() => _cartscreenState();
}

class _cartscreenState extends State<cartscreen> {
  int quantity =1;
   final int BreadPrice =25;
   final int deliveryCharges =50;
   @override
  void initState() {
    super.initState();
    quantity=widget.initialQuantity;
  }
  @override
  Widget build(BuildContext context) {
    int subtotal = quantity * BreadPrice;
    int total =subtotal + deliveryCharges;
    return Scaffold(
      backgroundColor: Color(0xffF7F7F7),
      appBar: AppBar(
        title: Text('My Cart',style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
body: SingleChildScrollView(
  padding:EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Order Details',style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),),
        SizedBox(height: 20,),
        Container(padding: EdgeInsets.all(25),
        decoration: BoxDecoration(color: Colors.white,
          borderRadius: BorderRadius.circular(15),

        ),
          child: Row(
            children: [
              Image.asset('assets/images/roti.jpg',height: 120,width: 120,fit: BoxFit.cover,),
              SizedBox(height: 15,),
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Fresh Delicious Bread',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
                  SizedBox(height: 5,),
                  Text('Rs $BreadPrice / Bread'),
                  SizedBox(height: 10,),
                  Row(children: [
                    IconButton(onPressed: (){
                      if(quantity>1){setState(() {
                        quantity--;
                      });}
                    }, icon: Icon(Icons.remove_circle_outline)),
                    Text('$quantity',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                    IconButton(onPressed: (){
                      setState(() {
                        quantity++;
                      });
                    }, icon: Icon(Icons.add_circle_outline))
                  ],)
                ],
              ))
            ],
          ),
        ),
        SizedBox(height: 25,),
        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            children: [
              Text('Price Details',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
              SizedBox(height: 20,),
              priceRow(
                'Bread Price' ,
                'Rs, $subtotal',
              ),
              SizedBox(height: 12,),

              priceRow('Delivery charges',
                'Rs, $deliveryCharges'
              ),
              Divider(height: 25,),
              priceRow('Grand Total','Rs, $total',
              bold :true),



            ],
          ),
        ),
        SizedBox(height: 30,),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(onPressed: (){Navigator.push(context,
              MaterialPageRoute(builder: (context) => AddressScreen() ,));},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green,
              foregroundColor: Colors.white), child: Text('Confirm Order',style:
          TextStyle(fontSize: 16,fontWeight: FontWeight.bold),)),
        )
      ],
    ),
),
    );
  }
  Widget priceRow(String title,
      String price,{bool bold =false}
      ){return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title,style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      fontSize: bold ? 17:14
      ),),
      Text(price,style: TextStyle(fontSize: 16,fontWeight: bold ? FontWeight.bold : FontWeight.normal),)
    ],
  );

   }
}