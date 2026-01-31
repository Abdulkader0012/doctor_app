import 'package:flutter/material.dart';
import 'package:matcher/matcher.dart';
import 'package:untitled3/pages/Payment%20Method/payment_successfully.dart';

class ReviewSummary extends StatefulWidget {
  const ReviewSummary({super.key});

  @override
  State<ReviewSummary> createState() => _ReviewSummaryState();
}

class _ReviewSummaryState extends State<ReviewSummary> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent.shade700,

      body: Column(
        children: [
          /// TOP BLUE SECTION
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
            decoration: const BoxDecoration(
              color: Color(0xFF2962FF),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: const [
                    Icon(Icons.arrow_back_ios, color: Colors.white),
                    Expanded(
                      child: Center(
                        child: Text(
                          'Payment',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  '\$ 100.00',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          /// CONTENT
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  /// DOCTOR INFO
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/150?img=47',
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Dr. Olivia Turner, M.D.',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 15),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Dermato-Endocrinology',
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Row(
                            children: const [
                              Icon(Icons.star,
                                  size: 16, color: Colors.orange),
                              SizedBox(width: 4),
                              Text('5'),
                            ],
                          ),
                          const SizedBox(height: 4),
                          const Text('60',
                              style:
                              TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 20),
                  divider(),

                  infoRow('Date / Hour', 'Month 24, Year / 10:00 AM'),
                  infoRow('Duration', '30 Minutes'),
                  infoRow('Booking for', 'Another Person'),

                  divider(),

                  infoRow('Amount', '\$100.00'),
                  infoRow('Duration', '30 Minutes'),
                  infoRow('Total', '\$100'),

                  divider(),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Payment Method',
                        style: TextStyle(
                            fontSize: 13, color: Colors.grey),
                      ),
                      Row(
                        children: const [
                          Text(
                            'Card',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Change',
                            style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// PAY BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2962FF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(26),
                        ),
                      ),
                      onPressed: () {


                        Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentSuccessfully(),));
                      },
                      child: const Text(
                        'Pay Now',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600,color: Colors.white),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(fontSize: 13, color: Colors.grey)),
          Text(value,
              style:
              const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  static Widget divider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Divider(color: Colors.grey.shade300),




    );
  }
}
