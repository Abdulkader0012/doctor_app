import 'package:flutter/material.dart';
import 'package:untitled3/pages/doctor/doctor1.dart';
import 'package:untitled3/pages/doctor/doctor2.dart';
import 'package:untitled3/pages/doctor/doctor3.dart';
import 'package:untitled3/pages/doctor/doctor4.dart';
import 'package:untitled3/pages/doctor/doctor5.dart';
import 'package:untitled3/pages/doctor/doctor6.dart';
import 'package:untitled3/pages/notifications/notifications.dart';
import 'package:untitled3/pages/profile/profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int navIndex = 0;
  int selectedDate = 11;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Hi, WelcomeBack",
                        style: TextStyle(color: Colors.black),
                      ),
                      Text(
                        "John Doe",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: const [
                      Icon(Icons.notifications_none),
                      SizedBox(width: 12),
                      Icon(Icons.settings_outlined),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔍 Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Search doctor, drugs, articles...",
                    border: InputBorder.none,
                    icon: Icon(Icons.search),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// 📅 Date Selector
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    int date = 9 + index;
                    bool isSelected = selectedDate == date;

                    return GestureDetector(
                      onTap: () {
                        setState(() => selectedDate = date);
                      },
                      child: Container(
                        width: 60,
                        margin: const EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF2563EB)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              date.toString(),
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.blue,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 4),
                            Text(
                              index == 0 ? "Wed" : "Sund",
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white70
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              /// 🩺 Appointment Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF4FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "9 AM - 12 AM | Wednesday - Today",
                      style: TextStyle(color: Colors.black),
                    ),
                    SizedBox(height: 8),
                    GestureDetector(
                      onTap: () {},

                      child: Text(
                        "Dr. Olivia Turner, M.D.",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ),

                    Text(
                      "Dermato-Endocrinology",
                      style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),

              /// 👨‍⚕️ Doctor List
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Doctor1(),));
                },
                child: Row(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(23),
                        image: DecorationImage(
                          image: AssetImage("assets/images/dd1.png"),
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr. Olivia Turner, M.D.",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.blueAccent,
                            fontSize: 20,
                          ),
                        ),
                        Text("Cosmetic Bioengineering"),
                      ],
                    ),
                    SizedBox(width: 50),
                    Icon(Icons.chat_bubble_outline),
                  ],
                ),
              ),
              SizedBox(height: 20),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Doctor2(),));
                },

                child: Row(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(23),
                        image: DecorationImage(
                          image: AssetImage("assets/images/dd2.png"),
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr.Alexander Bennett Ph.D.",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.blueAccent,
                            fontSize: 20,
                          ),
                        ),
                        Text("Dermato-Genetics"),
                      ],
                    ),
                    SizedBox(width: 6),
                    Icon(Icons.chat_bubble_outline),
                  ],
                ),
              ),

              SizedBox(height: 20),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Doctor3(),));
                },

                child: Row(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(23),
                        image: DecorationImage(
                          image: AssetImage("assets/images/dd3.png"),
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr.Sophia Martinez,Ph.D.",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.blueAccent,
                            fontSize: 20,
                          ),
                        ),
                        Text("Cosmetic Bioengineering"),
                      ],
                    ),
                    SizedBox(width: 20),
                    Icon(Icons.chat_bubble_outline),
                  ],
                ),
              ),
              SizedBox(height: 20),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Doctor4(),));
                },
                child: Row(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(23),
                        image: DecorationImage(
                          image: AssetImage("assets/images/dd4.png"),
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr.Michael Davidson,M.D.",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.blueAccent,
                            fontSize: 20,
                          ),
                        ),
                        Text("Nano-Dermatology"),
                      ],
                    ),
                    SizedBox(width: 20),
                    Icon(Icons.chat_bubble_outline),
                  ],
                ),
              ),
              SizedBox(height: 20),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Doctor5(),));
                },
                child: Row(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(23),
                        image: DecorationImage(
                          image: AssetImage("assets/images/dd5.png"),
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr. Sophia Martinez, Ph.D",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.blueAccent,
                            fontSize: 20,
                          ),
                        ),
                        Text("Dermato-Genetics"),
                      ],
                    ),
                    SizedBox(width: 20),
                    Icon(Icons.chat_bubble_outline),
                  ],
                ),
              ),
              SizedBox(height: 20),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Doctor6(),));
                },
                child: Row(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(23),
                        image: DecorationImage(
                          image: AssetImage("assets/images/dd6.png"),
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr. Sophia Martinez, Ph.D",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.blueAccent,
                            fontSize: 20,
                          ),
                        ),
                        Text("Cosmetic Bioengineering"),
                      ],
                    ),
                    SizedBox(width: 20),
                    Icon(Icons.chat_bubble_outline),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      /// 🔵 Bottom Navigation
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: const Color(0xFF2563EB),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                },
                icon: Icon(Icons.home, size: 30, color: Colors.white),
              ),
              IconButton(
                onPressed: () {


                  Navigator.push(context, MaterialPageRoute(builder: (context) => Notifications(),));
                },
                icon: Icon(
                  Icons.chat_bubble_outline,
                  size: 30,
                  color: Colors.white,
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Profile(),));

                },
                icon: Icon(
                  Icons.person_outline,
                  size: 30,
                  color: Colors.white,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.calendar_month_outlined,
                  size: 30,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 Doctor Tile Widget
  Widget doctorTile(String name, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const CircleAvatar(radius: 26),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(title, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const Icon(Icons.chat_bubble_outline),
        ],
      ),
    );
  }

  /// 🔹 Navigation Icon
  Widget navIcon(IconData icon, int index) {
    return GestureDetector(
      onTap: () => setState(() => navIndex = index),
      child: Icon(icon, color: Colors.white, size: 26),
    );
  }
}
