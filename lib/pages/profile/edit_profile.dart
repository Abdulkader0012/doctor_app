import 'package:flutter/material.dart';
import 'package:untitled3/pages/profile/profile.dart';
import 'package:untitled3/pages/profile/settings.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  @override
  Widget build(BuildContext context) {
    bool _obscurePassword = true;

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
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.settings, color: Colors.blueAccent.shade700),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),

            /// 👤 Profile Image + Edit Icon
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage("assets/images/dd1.png"),
                  ),

                ],
              ),
            ),





            Text(
              "Full name",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 20),
            TextFormField(
              decoration: InputDecoration(
                hintText: "Full name",
                  hintStyle: TextStyle(color: Colors.blueAccent.shade700),


            ),

             ),

            SizedBox(height: 10),
            Text(
              "Email ",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
            ),
            SizedBox(height: 10),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'example@example.com',
                hintStyle: TextStyle(color: Colors.blueAccent.shade700),
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Mobile Number ",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
            ),
            SizedBox(height: 10),
            TextFormField(
              decoration: InputDecoration(
                hintText: '01760651817',
                hintStyle: TextStyle(color: Colors.blueAccent.shade700),
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Password ",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
            ),
            SizedBox(height: 15),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Password',
                hintStyle: TextStyle(color: Colors.blueAccent.shade700),

                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Date of birth ",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
            ),
            SizedBox(height: 15),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'DD/MM/YY',
                hintStyle: TextStyle(color: Colors.blueAccent.shade700),
              ),
            ),
            SizedBox(height: 40,),
            Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 108.0),
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent.shade700,
                          foregroundColor: Colors.white
                      ),

                      onPressed: (){

                        Navigator.push(context, MaterialPageRoute(builder: (context) => Profile(),));
                      }, child: Text("Update Profile",)),
                ))
          ],

        ),
      ),
    );
  }
}
