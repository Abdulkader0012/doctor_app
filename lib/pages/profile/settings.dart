import 'package:flutter/material.dart';
import 'package:matcher/matcher.dart';
import 'package:untitled3/pages/home.dart';
import 'package:untitled3/pages/profile/logout.dart';
import 'package:untitled3/pages/profile/notification_setting.dart';
import 'package:untitled3/pages/profile/password_manager.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
      ),

      body: Column(children: [

        SizedBox(height: 30,),
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationSetting(),));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Row(
              children: [
                Icon(Icons.notifications,color: Colors.blueAccent.shade700,),
                SizedBox(width: 10),
                Text("notification setting", style: TextStyle(fontSize: 20)),
                SizedBox(width: 124),
                Icon(Icons.arrow_forward_ios_sharp,color: Colors.blueAccent.shade700,),
              ],
            ),

          ),
        ),

        SizedBox(height: 30,),
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => PasswordManager(),));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Row(
              children: [
                Icon(Icons.vpn_key_off,color: Colors.blueAccent.shade700,),
                SizedBox(width: 10),
                Text("password manager", style: TextStyle(fontSize: 20)),
                SizedBox(width: 114),
                Icon(Icons.arrow_forward_ios_sharp,color: Colors.blueAccent.shade700,),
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
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Row(
              children: [
                Icon(Icons.account_circle_outlined,color: Colors.blueAccent.shade700,),
                SizedBox(width: 10),
                Text("delete account", style: TextStyle(fontSize: 20)),
                SizedBox(width: 154),
                Icon(Icons.arrow_forward_ios_sharp,color: Colors.blueAccent.shade700,),
              ],
            ),

          ),
        ),

      ],),

    );
  }
}
