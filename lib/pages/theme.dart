import 'package:flutter/material.dart';
import 'package:untitled3/pages/fast_screen.dart';



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: _lightThemeData(),
      darkTheme: _darktThemeData(),

      themeMode: ThemeMode.system,

      home: FastScreen(),
    );
  }
  ThemeData _lightThemeData(){
    return ThemeData(
      brightness: Brightness.light,

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          fixedSize: Size.fromWidth(double.maxFinite),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(30),
          ),
        ),
      ),

      appBarTheme: AppBarThemeData(
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.blueAccent.shade700,
          titleTextStyle: TextStyle(
              color: Colors.blueAccent.shade700,
              fontSize: 25,
              fontWeight:FontWeight.w700
          )
      ),
      inputDecorationTheme: InputDecorationTheme(
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.blueAccent.shade700),
        ),

        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.blueAccent.shade700),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.blueAccent.shade700),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.red),
        ),

      ),


    );
  }

  ThemeData _darktThemeData(){
    return ThemeData(
      brightness: Brightness.dark,

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          fixedSize: Size.fromWidth(double.maxFinite),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(30),
          ),
        ),
      ),

      appBarTheme: AppBarThemeData(
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.blueAccent.shade700,
          titleTextStyle: TextStyle(
              color: Colors.blueAccent.shade700,
              fontSize: 25,
              fontWeight:FontWeight.w700
          )
      ),
      inputDecorationTheme: InputDecorationTheme(
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.blueAccent.shade700),
        ),

        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.blueAccent.shade700),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.blueAccent.shade700),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.red),
        ),

      ),


    );
  }
}
