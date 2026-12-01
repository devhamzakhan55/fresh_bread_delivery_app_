import 'package:flutter/material.dart';
import 'order_success_screen.dart';
class OrderConfirmationScreen extends StatelessWidget {
  final String name;
  final String phone;
  final String houseNumber;
  final String street;
  final String area;
  final String instructions;

  const OrderConfirmationScreen({
    super.key,
    required this.name,
    required this.phone,
    required this.houseNumber,
    required this.street,
    required this.area,
    required this.instructions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Confirmation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Delivery Address',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
          
              const SizedBox(height: 20),
          
              Text('Name: $name'),
              Text('Phone: $phone'),
              Text('House: $houseNumber'),
              Text('Street: $street'),
              Text('Area: $area'),
              Text('Instructions: $instructions'),
              SizedBox(height: 20,),
              Text('Order Summary',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              SizedBox(height: 15,),
              Text('Bread Quantity :2'),
              SizedBox(height: 10,),
              Text('Price per Bread ; Rs,25'),
              SizedBox(height: 10,),
              Text('Total Price : Rs,50'),
          
              const SizedBox(height: 30),
          
          
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
          
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
          
                  child:ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => OrderSuccessScreen(),));
                  }, child:Text(
                    'Confirm Order',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ), )
          
          
          
          
                ),
              ),
          
          
          
          
          
          
            ],
          ),
        ),
      ),
    );
  }
}
