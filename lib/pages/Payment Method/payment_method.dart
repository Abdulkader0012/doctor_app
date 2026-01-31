import 'package:flutter/material.dart';
import 'package:matcher/matcher.dart';
import 'package:untitled3/pages/Payment%20Method/payment_methodc.dart';

class PaymentMethod extends StatefulWidget {
  const PaymentMethod({super.key});

  @override
  State<PaymentMethod> createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
  String selectedMethod = 'card';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
        title: const Text(
          'Payment Method',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Credit & Debit Card',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            paymentTile(
              icon: Icons.credit_card,
              title: 'Add New Card',
              value: 'card',
            ),

            const SizedBox(height: 30),

            const Text(
              'More Payment Option',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),

            paymentTile(
              icon: Icons.apple,
              title: 'Apple Pay',
              value: 'apple',
            ),
            const SizedBox(height: 14),

            paymentTile(
              icon: Icons.paypal,
              title: 'PayPal',
              value: 'paypal',
            ),
            const SizedBox(height: 14),

            paymentTile(
              icon: Icons.g_mobiledata,
              title: 'Google Pay',
              value: 'google',
            ),
            SizedBox(height: 30,),
            Center(child: TextButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentMethodc(),));
            }, child: Text("Next")))
          ],
          
        ),
      ),
    );
  }

  Widget paymentTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Radio<String>(
            value: value,
            groupValue: selectedMethod,
            activeColor: Colors.blue,
            onChanged: (val) {
              setState(() {
                selectedMethod = val!;
              });
            },
          ),
        ],
      ),
      



    );
  }
}
