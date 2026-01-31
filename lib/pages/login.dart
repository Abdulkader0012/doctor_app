import 'package:flutter/material.dart';
import 'package:untitled3/pages/home.dart';
import 'package:untitled3/pages/profile/password_manager.dart';
import 'package:untitled3/pages/set_password.dart';
import 'package:untitled3/pages/sign_up.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Log In")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 34),
            Text(
              "Welcome",
              style: TextStyle(
                color: Colors.blueAccent.shade700,
                fontSize: 25,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 14),
            Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit, \nsed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ",
            ),
            SizedBox(height: 46),
            Text(
              "Email or Mobile Number",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
            ),
            SizedBox(height: 15),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'example@example.com',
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
                hintText: '*************',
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
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => PasswordManager(),));
                  },
                  child: Text(
                    "Forget Password",
                    style: TextStyle(color: Colors.blueAccent.shade700),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal:140),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent.shade700,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                },
                child: Text("Log In"),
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
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Text("Don’t have an account? "),
                TextButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => SignUp(),));
                }, child: Text("Sign Up",style: TextStyle(color: Colors.blueAccent.shade700),))
            ],)
          ],
        ),
      ),
    );
  }
}

