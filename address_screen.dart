import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'order_confirmatin_screen.dart';
class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
final _formKey =GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final houseController = TextEditingController();
  final streetController = TextEditingController();
  final areaController = TextEditingController();
  final instructionController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    houseController.dispose();
    streetController.dispose();
    areaController.dispose();
    instructionController.dispose();
    super.dispose();
  }

  Widget addressField({
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),

      appBar: AppBar(
        title: const Text('Delivery Address'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  'Where should we deliver?',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Enter your delivery details below.',
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 25),

                const Text('Customer Name'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: nameController,
                   decoration: InputDecoration(
                     labelText: 'Enter Your name'
                   ),
                  validator: (value){if(value== null || value.trim().isEmpty){
                    return 'plase enter your name';
                  }
                  return null;},
                ),

                const SizedBox(height: 18),

                const Text('Mobile Number'),
                const SizedBox(height: 8),
                TextFormField(
                  validator: (value){
                    if(value == null || value.trim().isEmpty){
                      return 'Please enter your phone number';
                    }
                    if(value.trim().length !=11){
                      return 'Enter a valid 11-digit number';
                    }
                    return null;
                  },
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                ),

                 SizedBox(height: 18),

                Text('House Number'),
                 SizedBox(height: 8),
                addressField(
                  hint: 'Enter house number',
                  controller: houseController,
                ),

                 SizedBox(height: 18),

                Text('Street / Mohalla'),
                 SizedBox(height: 8),
                TextFormField(
                  validator: (value){
                    if (value ==null|| value.trim().isEmpty){
                      return 'Please enter your street or mohall';
                    }
                    return null;
                  },
                  controller: streetController,
                ),

                const SizedBox(height: 18),

                const Text('Area / City'),
                const SizedBox(height: 8),
                addressField(
                  hint: 'Enter area and city',
                  controller: areaController,
                ),

                const SizedBox(height: 18),

                const Text('Delivery Instructions (Optional)'),
                const SizedBox(height: 8),
                addressField(
                  hint: 'Any special instructions?',
                  controller: instructionController,
                  maxLines: 3,
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {

                      if (nameController.text.trim().isEmpty |
                          phoneController.text.trim().isEmpty|
                          houseController.text.trim().isEmpty|
                          streetController.text.trim().isEmpty|
                          areaController.text.trim().isEmpty) {

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Please fill all required fields',
                            ),
                          ),
                        );

                        return;
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Address saved successfully!',
                          ),
                        ),
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    child: ElevatedButton(onPressed: (){
                      if(_formKey.currentState!.validate()){
                      Navigator.push(context, MaterialPageRoute(builder: (context) =>OrderConfirmationScreen
                        (name: nameController.text, phone: phoneController.text, houseNumber: houseController.text,
                          street: streetController.text, area: areaController.text, instructions: instructionController.text) ,));}

                    },style: ElevatedButton.styleFrom(), child:Text(
                      'Confirm Address',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ), )




                    ,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
