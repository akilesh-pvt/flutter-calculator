import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const Calculator(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String _display = '0';
  String _previousOperand = '';
  String _operator = '';
  bool _waitingForNewOperand = false;

  void _inputNumber(String number) {
    setState(() {
      if (_waitingForNewOperand) {
        _display = number;
        _waitingForNewOperand = false;
      } else {
        _display = _display == '0' ? number : _display + number;
      }
    });
  }

  void _inputOperator(String operator) {
    setState(() {
      if (_previousOperand.isNotEmpty && !_waitingForNewOperand) {
        _calculate();
      }
      _previousOperand = _display;
      _operator = operator;
      _waitingForNewOperand = true;
    });
  }

  void _calculate() {
    if (_previousOperand.isEmpty || _operator.isEmpty) return;

    double prev = double.parse(_previousOperand);
    double current = double.parse(_display);
    double result = 0;

    switch (_operator) {
      case '+':
        result = prev + current;
        break;
      case '-':
        result = prev - current;
        break;
      case '*':
        result = prev * current;
        break;
      case '/':
        if (current == 0) {
          setState(() {
            _display = 'Error';
            _previousOperand = '';
            _operator = '';
            _waitingForNewOperand = true;
          });
          return;
        }
        result = prev / current;
        break;
    }

    setState(() {
      _display = result % 1 == 0 ? result.toInt().toString() : result.toString();
      _previousOperand = '';
      _operator = '';
      _waitingForNewOperand = true;
    });
  }

  void _clear() {
    setState(() {
      _display = '0';
      _previousOperand = '';
      _operator = '';
      _waitingForNewOperand = false;
    });
  }

  void _inputDecimal() {
    setState(() {
      if (_waitingForNewOperand) {
        _display = '0.';
        _waitingForNewOperand = false;
      } else if (!_display.contains('.')) {
        _display += '.';
      }
    });
  }

  Widget _buildButton(String text, {Color? color, Color? textColor}) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: () {
            if (text == 'C') {
              _clear();
            } else if (text == '=') {
              _calculate();
            } else if (['+', '-', '*', '/'].contains(text)) {
              _inputOperator(text);
            } else if (text == '.') {
              _inputDecimal();
            } else {
              _inputNumber(text);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[200],
            foregroundColor: textColor ?? Colors.black,
            padding: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: Colors.black,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _display,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('C', color: Colors.orange, textColor: Colors.white),
                        _buildButton('±', color: Colors.grey[400]),
                        _buildButton('%', color: Colors.grey[400]),
                        _buildButton('/', color: Colors.orange, textColor: Colors.white),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('7'),
                        _buildButton('8'),
                        _buildButton('9'),
                        _buildButton('*', color: Colors.orange, textColor: Colors.white),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('4'),
                        _buildButton('5'),
                        _buildButton('6'),
                        _buildButton('-', color: Colors.orange, textColor: Colors.white),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('1'),
                        _buildButton('2'),
                        _buildButton('3'),
                        _buildButton('+', color: Colors.orange, textColor: Colors.white),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Container(
                            margin: const EdgeInsets.all(4),
                            child: ElevatedButton(
                              onPressed: () => _inputNumber('0'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey[200],
                                foregroundColor: Colors.black,
                                padding: const EdgeInsets.all(20),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                '0',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        _buildButton('.'),
                        _buildButton('=', color: Colors.orange, textColor: Colors.white),
                      ],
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
}
