/* ============== AGAO AKILA ROIS=======import 

*/


import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculatrice Flutter',
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _firstNumber = TextEditingController();
  final TextEditingController _secondNumber = TextEditingController();
  String operation = '+';
  String result = '';
  bool langue = true;

  void calculer() {
    double num1 = double.tryParse(_firstNumber.text) ?? 0;
    double num2 = double.tryParse(_secondNumber.text) ?? 0;
    double res;

    switch (operation) {
      case '+':
        res = num1 + num2;
        break;
      case '-':
        res = num1 - num2;
        break;
      case '*':
        res = num1 * num2;
        break;
      case '/':
        res = num1 / num2;
        break;
      default:
        res = 0;
    }
  setState(() {
      result = (langue ? 'Résultat: ' : 'Result: ') + res.toString();
    });
  }

  void _toggleLanguage() {
    setState(() {
      langue = !langue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(langue ? 'Calculatrice' : 'Calculator'),
        actions: [
          IconButton(
            icon: Icon(Icons.language),
            onPressed: _toggleLanguage,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _firstNumber,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: langue ? 'Enter le Premier Nombre' : 'Enter First Number'),
            ),
            TextField(
              controller: _secondNumber,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: langue ? 'Enter le Deuxième Nombre' : 'Enter Second Number'),
            ),
            DropdownButton<String>(
              value: operation,
              items: <String>['+', '-', '*','/'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  operation = newValue!;
                });
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculer,
              child: Text(langue ? 'Calculer' : 'Calculate'),
            ),
            SizedBox(height: 20),
            Text(
              result,
              style: TextStyle(fontSize: 20),selectionColor: Color.fromARGB(0, 86, 0, 11),
              
            ),
          ],
        ),
      ),
      
    );
  }
}