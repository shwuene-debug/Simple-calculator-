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
      title: 'Calculator',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1E1E2E),
      ),
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String _display = '0';
  double _firstNum = 0;
  String _operator = '';
  bool _resetNext = false;

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        _display = '0';
        _firstNum = 0;
        _operator = '';
        _resetNext = false;
        return;
      }

      if (value == '⌫') {
        if (_resetNext || _display.length <= 1) {
          _display = '0';
          _resetNext = false;
        } else {
          _display = _display.substring(0, _display.length - 1);
        }
        return;
      }

      if (value == '+' || value == '−' || value == '×' || value == '÷') {
        _firstNum = double.tryParse(_display) ?? 0;
        _operator = value;
        _resetNext = true;
        return;
      }

      if (value == '=') {
        if (_operator.isEmpty) return;
        final secondNum = double.tryParse(_display) ?? 0;
        double result = 0;

        if (_operator == '+') {
          result = _firstNum + secondNum;
        } else if (_operator == '−') {
          result = _firstNum - secondNum;
        } else if (_operator == '×') {
          result = _firstNum * secondNum;
        } else if (_operator == '÷') {
          if (secondNum == 0) {
            _display = 'Error';
            _operator = '';
            _resetNext = true;
            return;
          }
          result = _firstNum / secondNum;
        }

        _display = _formatResult(result);
        _operator = '';
        _resetNext = true;
        return;
      }

      if (value == '.') {
        if (_resetNext) {
          _display = '0.';
          _resetNext = false;
        } else if (!_display.contains('.')) {
          _display += '.';
        }
        return;
      }

      if (_display == '0' || _resetNext) {
        _display = value;
        _resetNext = false;
      } else {
        _display += value;
      }
    });
  }

  String _formatResult(double value) {
    if (value.isNaN || value.isInfinite) return 'Error';
    if (value % 1 == 0) return value.toInt().toString();
    return value.toString();
  }

  Color _buttonColor(String label) {
    if (label == 'C') return const Color(0xFFEF4444);
    if (label == '=') return const Color(0xFF10B981);
    if (label == '+' || label == '−' || label == '×' || label == '÷') {
      return const Color(0xFFF59E0B);
    }
    return const Color(0xFF3B3B52);
  }

  @override
  Widget build(BuildContext context) {
    const rows = [
      ['C', '⌫', '', '÷'],
      ['7', '8', '9', '×'],
      ['4', '5', '6', '−'],
      ['1', '2', '3', '+'],
      ['0', '.', '', '='],
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  width: double.infinity,
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    _display,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 4,
                child: Column(
                  children: rows.map((row) {
                    return Expanded(
                      child: Row(
                        children: row.map((label) {
                          if (label.isEmpty) {
                            return const Expanded(child: SizedBox());
                          }
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(6),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _buttonColor(label),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                onPressed: () => _onButtonPressed(label),
                                child: Text(
                                  label,
                                  style: const TextStyle(fontSize: 24),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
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
