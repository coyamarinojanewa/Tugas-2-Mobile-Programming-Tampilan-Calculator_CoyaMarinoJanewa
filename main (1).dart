import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: FancyCalculator(),
    );
  }
}

class FancyCalculator extends StatefulWidget {
  @override
  State<FancyCalculator> createState() => _FancyCalculatorState();
}

class _FancyCalculatorState extends State<FancyCalculator> {
  String input = "";
  String result = "0";

  void onTap(String value) {
    setState(() {
      if (value == "AC") {
        input = "";
        result = "0";
      } else if (value == "=") {
        calculate();
      } else {
        input += value;
      }
    });
  }

  void calculate() {
    try {
      final exp = input.replaceAll("×", "*").replaceAll("÷", "/");
      result = _simpleCalc(exp).toString();
    } catch (e) {
      result = "Error";
    }
  }

  double _simpleCalc(String exp) {
    final parts = RegExp(r'(\d+)([+\-*/])(\d+)').firstMatch(exp);
    if (parts == null) return 0;

    double a = double.parse(parts.group(1)!);
    double b = double.parse(parts.group(3)!);
    String op = parts.group(2)!;

    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '*':
        return a * b;
      case '/':
        return a / b;
      default:
        return 0;
    }
  }

  Widget buildBtn(String text,
      {Color color = Colors.white24, Color textColor = Colors.white}) {
    return GestureDetector(
      onTap: () => onTap(text),
      child: Container(
        margin: EdgeInsets.all(8),
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 8,
              offset: Offset(2, 4),
            )
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(fontSize: 22, color: textColor),
          ),
        ),
      ),
    );
  }

  Widget buildRow(List<Widget> children) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(vertical: 40),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E1E2E), Color(0xFF111827)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Display
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(input,
                      style: TextStyle(fontSize: 28, color: Colors.white70)),
                  SizedBox(height: 10),
                  Text(result,
                      style: TextStyle(
                          fontSize: 40, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Buttons
            buildRow([
              buildBtn("AC", color: Colors.redAccent),
              buildBtn("÷", color: Colors.orange),
              buildBtn("×", color: Colors.orange),
              buildBtn("-", color: Colors.orange),
            ]),
            buildRow([
              buildBtn("7"),
              buildBtn("8"),
              buildBtn("9"),
              buildBtn("+", color: Colors.orange),
            ]),
            buildRow([
              buildBtn("4"),
              buildBtn("5"),
              buildBtn("6"),
              buildBtn("=",
                  color: Colors.greenAccent, textColor: Colors.black),
            ]),
            buildRow([
              buildBtn("1"),
              buildBtn("2"),
              buildBtn("3"),
              buildBtn("0"),
            ]),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}