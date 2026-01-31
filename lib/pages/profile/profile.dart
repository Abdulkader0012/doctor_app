import 'package:flutter/material.dart';
import 'package:untitled3/pages/Payment%20Method/payment_method.dart';
import 'package:untitled3/pages/home.dart';
import 'package:untitled3/pages/profile/edit_profile.dart';
import 'package:untitled3/pages/profile/help.dart';
import 'package:untitled3/pages/profile/logout.dart';
import 'package:untitled3/pages/profile/privacy_policy.dart';
import 'package:untitled3/pages/profile/settings.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "My Profile",
          style: TextStyle(
            color: Colors.blueAccent.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Center(
        child: Column(
          children: [
            SizedBox(height: 60),

            /// 👤 Profile Image + Edit Icon
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage("assets/images/dd1.png"),
                ),

                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => EditProfile(),));

                  }, icon: Icon(Icons.edit)),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              "John Doe",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 80,),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => EditProfile(),));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  children: [
                    Icon(Icons.perm_identity),
                    SizedBox(width: 10),
                    Text("Profile", style: TextStyle(fontSize: 20)),
                    SizedBox(width: 230),
                    Icon(Icons.arrow_forward_ios_sharp),
                  ],
                ),

              ),
            ),
            SizedBox(height: 30,),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  children: [
                    Icon(Icons.favorite_outline),
                    SizedBox(width: 10),
                    Text("Favorite", style: TextStyle(fontSize: 20)),
                    SizedBox(width: 224),
                    Icon(Icons.arrow_forward_ios_sharp),
                  ],
                ),

              ),
            ),
            SizedBox(height: 30,),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentMethod(),));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  children: [
                    Icon(Icons.payment_outlined),
                    SizedBox(width: 10),
                    Text("Payment Method", style: TextStyle(fontSize: 20)),
                    SizedBox(width: 134),
                    Icon(Icons.arrow_forward_ios_sharp),
                  ],
                ),

              ),
            ),
            SizedBox(height: 30,),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => PrivacyPolicy(),));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  children: [
                    Icon(Icons.lock_outline),
                    SizedBox(width: 10),
                    Text("Privacy Policy", style: TextStyle(fontSize: 20)),
                    SizedBox(width: 164),
                    Icon(Icons.arrow_forward_ios_sharp),
                  ],
                ),

              ),
            ),
            SizedBox(height: 30,),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Settings(),));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  children: [
                    Icon(Icons.settings),
                    SizedBox(width: 10),
                    Text("Settings", style: TextStyle(fontSize: 20)),
                    SizedBox(width: 214),
                    Icon(Icons.arrow_forward_ios_sharp),
                  ],
                ),

              ),
            ),
            SizedBox(height: 30,),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Help(),));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  children: [
                    Icon(Icons.help_outline),
                    SizedBox(width: 10),
                    Text("Help", style: TextStyle(fontSize: 20)),
                    SizedBox(width: 256),
                    Icon(Icons.arrow_forward_ios_sharp),
                  ],
                ),

              ),
            ),

            SizedBox(height: 30,),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Logout(),));
              },
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 10),
                    Text("Logout", style: TextStyle(fontSize: 20,)),
                    SizedBox(width: 226),
                    Icon(Icons.arrow_forward_ios_sharp),
                  ],
                ),

              ),
            ),

          ],
        ),
      ),
    );
  }
}
