import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();

  String result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          TextFormField(controller: num1, key: Key("num1")), //10
          TextFormField(controller: num2, key: Key("num2")), //10

          ElevatedButton(
            key: Key("btnAdd"),
            onPressed: () {
              int sum = int.parse(num1.text) + int.parse(num2.text);
              setState(() {
                result = "sum is $sum";
              });
            },
            child: Text("Add"),
          ),

          result.isEmpty ? SizedBox() : Text(result),

          //list of widgets

          //List of data
          // ListView.builder(itemBuilder: itemBuilder)
        ],
      ),
    );
  }
}
