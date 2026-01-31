import 'package:flutter/material.dart';
import 'package:matcher/matcher.dart';

class NotificationSetting extends StatefulWidget {
  const NotificationSetting({super.key});

  @override
  State<NotificationSetting> createState() => _NotificationSettingState();
}

class _NotificationSettingState extends State<NotificationSetting> {

  bool generalNotification = true;
  bool sound = true;
  bool soundCall = true;
  bool vibrate = false;
  bool specialOffers = false;
  bool payments = true;
  bool promoDiscount = false;
  bool cashback = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notification Setting"),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            buildSwitch("General Notification", generalNotification,
                    (value) {
                  setState(() => generalNotification = value);
                }),
            buildSwitch("Sound", sound, (value) {
              setState(() => sound = value);
            }),
            buildSwitch("Sound Call", soundCall, (value) {
              setState(() => soundCall = value);
            }),
            buildSwitch("Vibrate", vibrate, (value) {
              setState(() => vibrate = value);
            }),
            buildSwitch("Special Offers", specialOffers, (value) {
              setState(() => specialOffers = value);
            }),
            buildSwitch("Payments", payments, (value) {
              setState(() => payments = value);
            }),
            buildSwitch("Promo And Discount", promoDiscount, (value) {
              setState(() => promoDiscount = value);
            }),
            buildSwitch("Cashback", cashback, (value) {
              setState(() => cashback = value);
            }),
          ],
        ),
      ),
    );
  }

  Widget buildSwitch(
      String title, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      value: value,
      activeColor: Colors.white,
      activeTrackColor: const Color(0xFF2F66FF),
      inactiveThumbColor: Colors.white,
      inactiveTrackColor: const Color(0xFFD0DBFF),
      onChanged: onChanged,


    );
  }
}
