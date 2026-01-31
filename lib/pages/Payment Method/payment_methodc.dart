import 'package:flutter/material.dart';
import 'package:matcher/matcher.dart';
import 'package:untitled3/pages/Payment%20Method/review_summary.dart';
class PaymentMethodc extends StatefulWidget {
  const PaymentMethodc({super.key});

  @override
  State<PaymentMethodc> createState() => _PaymentMethodcState();
}

class _PaymentMethodcState extends State<PaymentMethodc> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const Icon(Icons.arrow_back_ios, color: Colors.black),
        title: const Text(
          'Add Card',
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// CARD PREVIEW
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Color(0xFF4A7BFF), Color(0xFF2F5BFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        height: 24,
                        width: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.white),
                        ),
                      ),
                    ),
                     Spacer(),
                     Text(
                      '123 120 0120 32',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Card Holder Name',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 10),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'John Doe',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Expiry Date',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 10),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '04/28',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

             SizedBox(height: 30),

            /// INPUT FIELDS
             Text('Card Holder Name',
                style: TextStyle(fontWeight: FontWeight.w500)),
             SizedBox(height: 8),
            inputField(hint: 'John Doe'),

             SizedBox(height: 18),

             Text('Card Number',
                style: TextStyle(fontWeight: FontWeight.w500)),
             SizedBox(height: 8),
            inputField(hint: '123 120 0120 32'),

             SizedBox(height: 18),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text('Expiry Date',
                          style: TextStyle(fontWeight: FontWeight.w500)),
                       SizedBox(height: 8),
                      inputField(hint: '04/28'),
                    ],
                  ),
                ),
                 SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text('CVV',
                          style: TextStyle(fontWeight: FontWeight.w500)),
                       SizedBox(height: 8),
                      inputField(hint: '0000'),
                    ],
                  ),
                ),
              ],
            ),

             SizedBox(height: 40),

            /// SAVE BUTTON
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F5BFF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                onPressed: () {

                  Navigator.push(context, MaterialPageRoute(builder: (context) => ReviewSummary(),));
                },
                child: const Text(
                  'Save Card',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600,color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget inputField({required String hint}) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFF2F4FF),
        borderRadius: BorderRadius.circular(24),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.blueGrey),
          border: InputBorder.none,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        ),
      ),




    );
  }
}
