import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  String _expression = '';
  double? _firstNumber;
  String? _operation;
  bool _shouldResetDisplay = false;

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        _display = '0';
        _expression = '';
        _firstNumber = null;
        _operation = null;
        _shouldResetDisplay = false;
      } else if (value == '⌫') {
        if (_display.length > 1) {
          _display = _display.substring(0, _display.length - 1);
        } else {
          _display = '0';
        }
      } else if (value == '±') {
        if (_display != '0') {
          _display = _display.startsWith('-')
              ? _display.substring(1)
              : '-$_display';
        }
      } else if (value == '%') {
        double current = double.parse(_display);
        _display = (current / 100).toString();
      } else if (value == '+' ||
          value == '-' ||
          value == '×' ||
          value == '÷') {
        _firstNumber = double.parse(_display);
        _operation = value;
        _expression = '$_display $value';
        _shouldResetDisplay = true;
      } else if (value == '=') {
        if (_operation != null && _firstNumber != null) {
          double secondNumber = double.parse(_display);
          double result = 0;
          switch (_operation) {
            case '+':
              result = _firstNumber! + secondNumber;
              break;
            case '-':
              result = _firstNumber! - secondNumber;
              break;
            case '×':
              result = _firstNumber! * secondNumber;
              break;
            case '÷':
              if (secondNumber == 0) {
                _display = 'Error';
                _expression = '';
                _firstNumber = null;
                _operation = null;
                _shouldResetDisplay = true;
                return;
              }
              result = _firstNumber! / secondNumber;
              break;
          }
          _expression = '$_firstNumber $_operation $secondNumber =';
          _display = _formatNumber(result);
          _firstNumber = null;
          _operation = null;
          _shouldResetDisplay = true;
        }
      } else if (value == '.') {
        if (_shouldResetDisplay) {
          _display = '0.';
          _shouldResetDisplay = false;
        } else if (!_display.contains('.')) {
          _display += '.';
        }
      } else {
        if (_shouldResetDisplay) {
          _display = value;
          _shouldResetDisplay = false;
        } else {
          _display = _display == '0' ? value : _display + value;
        }
      }
    });
  }

  String _formatNumber(double num) {
    if (num == num.roundToDouble()) {
      return num.toInt().toString();
    }
    return num
        .toStringAsFixed(6)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  Widget _buildButton(String text, {Color? color, Color? textColor}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: AspectRatio(
          aspectRatio: 1.1,
          child: ElevatedButton(
            onPressed: () => _onButtonPressed(text),
            style: ElevatedButton.styleFrom(
              backgroundColor: color ?? const Color(0xFF333333),
              foregroundColor: textColor ?? Colors.white,
              shape: const CircleBorder(),
              elevation: 0,
            ),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w500,
                color: textColor ?? Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFFF9F0A);
    const lightGray = Color(0xFFA5A5A5);
    const darkGray = Color(0xFF333333);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _expression,
                      style: const TextStyle(fontSize: 24, color: Colors.white54),
                    ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _display,
                        style: const TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Column(
                children: [
                  Row(children: [
                    _buildButton('C', color: lightGray, textColor: Colors.black),
                    _buildButton('±', color: lightGray, textColor: Colors.black),
                    _buildButton('%', color: lightGray, textColor: Colors.black),
                    _buildButton('÷', color: orange),
                  ]),
                  Row(children: [
                    _buildButton('7'),
                    _buildButton('8'),
                    _buildButton('9'),
                    _buildButton('×', color: orange),
                  ]),
                  Row(children: [
                    _buildButton('4'),
                    _buildButton('5'),
                    _buildButton('6'),
                    _buildButton('-', color: orange),
                  ]),
                  Row(children: [
                    _buildButton('1'),
                    _buildButton('2'),
                    _buildButton('3'),
                    _buildButton('+', color: orange),
                  ]),
                  Row(children: [
                    _buildButton('0'),
                    _buildButton('.'),
                    _buildButton('⌫', color: darkGray),
                    _buildButton('=', color: orange),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
