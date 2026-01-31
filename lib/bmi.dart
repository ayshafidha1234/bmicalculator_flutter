import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class bmi extends StatefulWidget {
  const bmi({super.key});

  @override
  State<bmi> createState() => _bmiState();
}

class _bmiState extends State<bmi> {
  TextEditingController heightcontroller=TextEditingController();
  TextEditingController weightcontroller=TextEditingController();
  String result="";
  void calculate(){
    double height=double.parse(heightcontroller.text)/100;
    double weight=double.parse(weightcontroller.text);
    double bmi=weight/(height*height);
    setState(() {
      result="your bmi is ${bmi.toStringAsFixed(3)}";
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.greenAccent, Colors.white,Colors.cyanAccent], begin: Alignment.topCenter,
           end: Alignment.bottomCenter),
        
        ),
        child: Column(
          children: [
            SizedBox(height: 30),
            Text(
              "BMI CALCULATOR",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(
              height: 400,
              width: 300,
              child: Card(
                color: CupertinoColors.secondarySystemBackground,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      TextField(controller: heightcontroller,
                        decoration: InputDecoration(border: OutlineInputBorder(borderRadius:BorderRadius.circular(16),borderSide:BorderSide.none  ),
                          fillColor: Colors.lightBlueAccent,
                          filled: true,
                          labelText: "height(cm)",
                          prefixIcon: Icon(Icons.height),
                          hintStyle: TextStyle(fontStyle: FontStyle.italic),
                        ),
                      ),
                      SizedBox(height: 10,),
                      TextField(controller:weightcontroller,
                        decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(16),borderSide: BorderSide.none),
                          fillColor: Colors.cyan,
                          filled: true,
                          labelText: "weight(kg)",
                          prefixIcon: Icon(Icons.monitor_weight),
                        ),
                      ),
                      SizedBox(height: 60),
                  
                      SizedBox(
                        height: 70,
                        width: 250,
                        child: ElevatedButton(
                          onPressed: () {calculate();},
                          child: Text("calculate",style: TextStyle(fontSize:30)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.tealAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(16),
                            ),
                          ),
                        ),
                      ),
                      Text(result)
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
