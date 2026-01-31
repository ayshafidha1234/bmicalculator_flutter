import 'package:bmicalculator/bmi.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.greenAccent, Colors.white12, Colors.cyanAccent],
           begin: Alignment.topCenter,
           end: Alignment.bottomCenter
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 200),
            Text(
              "BMI\n CALCULATOR",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 46,
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic
              ),
            ),
            Text(
              "Calculate your body \n mass index easily",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, color: Colors.black38),
            ),
            SizedBox(height: 200),
            ElevatedButton(
              onPressed: () {Navigator.push(context, MaterialPageRoute(builder:(context) =>bmi() ,));},
              child: Text(
                "GET STARTED",
                style: TextStyle(fontSize: 28, color: Colors.black),
              ),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(35),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
