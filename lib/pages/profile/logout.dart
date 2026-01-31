import 'package:flutter/material.dart';
import 'package:matcher/matcher.dart';
import 'package:untitled3/pages/fast_screen.dart';
import 'package:untitled3/pages/profile/profile.dart';

class Logout extends StatefulWidget {
  const Logout({super.key});

  @override
  State<Logout> createState() => _LogoutState();
}

class _LogoutState extends State<Logout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF8FB1FF),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF8FB1FF),
        leading: IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => Profile(),));

        }, icon: Icon(Icons.arrow_back, color: Colors.white)),
        title: const Text("My Profile", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),

          /// Profile Image
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              const CircleAvatar(
                radius: 45,
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?img=3",
                ),
              ),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Color(0xFF2F66FF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, size: 14, color: Colors.white),
              ),
            ],
          ),

          const SizedBox(height: 10),

          const Text(
            "John Doe",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 30),

          /// White Container
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  profileItem(Icons.person, "Profile"),
                  profileItem(Icons.favorite, "Favourite"),
                  profileItem(Icons.credit_card, "Payment Method"),
                  profileItem(Icons.lock, "Privacy Policy"),
                  profileItem(Icons.settings, "Settings"),
                  profileItem(Icons.help_outline, "Help"),

                  const Spacer(),

                  /// Logout Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          showLogoutSheet(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:  Color(0xFF2F66FF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child:  Text("Logout",style: TextStyle(color: Colors.white),),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Profile Item
  Widget profileItem(IconData icon, String title) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor:  Color(0xFFEAF0FF),
        child: Icon(icon, color:  Color(0xFF2F66FF)),
      ),
      title: Text(title),
      trailing:  Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }

  /// Logout Bottom Sheet
  void showLogoutSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape:  RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding:  EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
               Text(
                "Logout",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
              ),
               SizedBox(height: 8),
               Text("are you sure you want to log out?"),
               SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child:  Text("Cancel"),
                    ),
                  ),
                   SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => FastScreen(),));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:  Color(0xFF2F66FF),
                      ),
                      child:  Text(
                        "Yes, Logout",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
