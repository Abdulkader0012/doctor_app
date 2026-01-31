import 'package:flutter/material.dart';
import 'package:untitled3/pages/set_password.dart';

import 'login.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("New Account")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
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
              SizedBox(height: 20),
              Center(
                child: Text(
                  "By continuing, you agree to \nTerms of Use and Privacy Policy",
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 80),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blueAccent.shade700,
                  ),
                  onPressed: () {

                    Navigator.push(context, MaterialPageRoute(builder: (context) => SetPassword(),));
                  },
                  child: Text("Sign Up", style: TextStyle(fontSize: 30)),
                ),
              ),
              SizedBox(height: 10),
              Center(child: Text("or sign up with")),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 78.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.g_mobiledata, size: 50),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.facebook_sharp, size: 50),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.fingerprint_sharp, size: 50),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20,),
              SafeArea(
                child: Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don’t have an account? "),
                    TextButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
                    }, child: Text("Log In",style: TextStyle(color: Colors.blueAccent.shade700),))
                  ],),
              )
            ],
          ),
        ),
      ),
    );
  }
}
