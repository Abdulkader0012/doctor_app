import 'package:flutter/material.dart';
 import 'package:untitled3/pages/sign_up.dart';

import 'login.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Column(
              children: [
                Image.asset("assets/images/lo1.png"),
                SizedBox(height: 20),
                Text(
                  "Dermatology center",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.blueAccent.shade700,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 184),

          Text(
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit, \nsed do eiusmod tempor incididunt ut labore et dolore \nmagna aliqua. ",
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 80),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent.shade700,
                foregroundColor: Colors.white,
              ),

              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Login()),
                );
              },
              child: Text("Log In", style: TextStyle(fontSize: 30)),
            ),
          ),
          SizedBox(height: 15),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 80),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.blueAccent.shade700,
                backgroundColor: Colors.blueAccent.shade100,
              ),
              onPressed: () {

                Navigator.push(context, MaterialPageRoute(builder: (context) => SignUp(),));
              },
              child: Text("Sign Up", style: TextStyle(fontSize: 30)),
            ),
          ),
        ],
      ),
    );
  }
}
