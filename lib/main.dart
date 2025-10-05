import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

List<String> buttonLabels = [
  '7', '8', '9', '/',
  '4', '5', '6', '*',
  '1', '2', '3', '-',
  '0', '.', '=', '+',
  'C', // Clear button
];

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  String _expression = '';
  String _result = '';

  void _onButtonPressed(String label) {
    setState(() {
      if (label == '=') {
        try {
          _result = _evaluateExpression(_expression);
        } catch (e) {
          _result = 'Error';
        }
      } else if (label == 'C') {
        _expression = '';
        _result = '';
      } else {
        _expression += label;
      }
    });
  }

  String _evaluateExpression(String expr) {
    expr = expr.replaceAll('×', '*').replaceAll('÷', '/');
    if (expr.isEmpty) return '';
    try {
      final tokens = RegExp(
        r'([0-9.]+|[+\-*/])',
      ).allMatches(expr).map((m) => m.group(0)!).toList();
      double total = double.parse(tokens[0]);
      int i = 1;
      while (i < tokens.length) {
        String op = tokens[i];
        double next = double.parse(tokens[i + 1]);
        if (op == '+')
          total += next;
        else if (op == '-')
          total -= next;
        else if (op == '*')
          total *= next;
        else if (op == '/')
          total /= next;
        i += 2;
      }
      return total.toString();
    } catch (e) {
      return 'Error';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(useMaterial3: true),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("CALCULATOR"),
          centerTitle: true,
          elevation: 20,
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 300,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _expression,
                      style: TextStyle(fontSize: 32, color: Colors.black87),
                      textAlign: TextAlign.right,
                    ),
                    SizedBox(height: 8),
                    Text(
                      _result,
                      style: TextStyle(fontSize: 24, color: Colors.blueGrey),
                      textAlign: TextAlign.right,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Card(
                margin: EdgeInsets.all(20),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: GridView.count(
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  children: buttonLabels.map((label) {
                    return Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: CalculatorButton(
                        label: label,
                        onPressed: () => _onButtonPressed(label),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CalculatorButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const CalculatorButton({
    Key? key,
    required this.label,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(label, style: TextStyle(fontSize: 24)),
    );
  }
}
