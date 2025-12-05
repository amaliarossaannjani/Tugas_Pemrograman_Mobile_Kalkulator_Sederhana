import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      home: SimpleCalculator(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
      ),
    ),
  );
}

class SimpleCalculator extends StatefulWidget {
  @override
  State<SimpleCalculator> createState() => _SimpleCalculatorState();
}

class _SimpleCalculatorState extends State<SimpleCalculator> {
  TextEditingController firstNumber = TextEditingController();
  TextEditingController secondNumber = TextEditingController();
  FocusNode firstFocus = FocusNode();
  FocusNode secondFocus = FocusNode();
  double result = 0;
  String lastOperation = "";
  bool isFirstNumberActive = true;

  double get num1 => double.tryParse(firstNumber.text) ?? 0;
  double get num2 => double.tryParse(secondNumber.text) ?? 0;

  @override
  void initState() {
    super.initState();
    firstFocus.addListener(() {
      if (firstFocus.hasFocus) {
        setState(() => isFirstNumberActive = true);
      }
    });
    secondFocus.addListener(() {
      if (secondFocus.hasFocus) {
        setState(() => isFirstNumberActive = false);
      }
    });
  }

  void inputNumber(String value) {
    setState(() {
      if (isFirstNumberActive) {
        firstNumber.text += value;
      } else {
        secondNumber.text += value;
      }
    });
  }

  void inputDecimal() {
    setState(() {
      if (isFirstNumberActive) {
        if (!firstNumber.text.contains('.')) {
          firstNumber.text += firstNumber.text.isEmpty ? '0.' : '.';
        }
      } else {
        if (!secondNumber.text.contains('.')) {
          secondNumber.text += secondNumber.text.isEmpty ? '0.' : '.';
        }
      }
    });
  }

  void deleteLastDigit() {
    setState(() {
      if (isFirstNumberActive && firstNumber.text.isNotEmpty) {
        firstNumber.text = firstNumber.text.substring(0, firstNumber.text.length - 1);
      } else if (!isFirstNumberActive && secondNumber.text.isNotEmpty) {
        secondNumber.text = secondNumber.text.substring(0, secondNumber.text.length - 1);
      }
    });
  }

  void hitung(String operasi) {
    setState(() {
      switch (operasi) {
        case '+':
          result = num1 + num2;
          lastOperation = '+';
          break;
        case '-':
          result = num1 - num2;
          lastOperation = '-';
          break;
        case '*':
          result = num1 * num2;
          lastOperation = '×';
          break;
        case '/':
          result = num2 == 0 ? 0 : num1 / num2;
          lastOperation = '÷';
          break;
        case 'pow':
          result = pow(num1, num2).toDouble();
          lastOperation = 'x^y';
          break;
        case 'sin':
          result = sin(num1 * pi / 180);
          lastOperation = 'sin';
          break;
        case 'cos':
          result = cos(num1 * pi / 180);
          lastOperation = 'cos';
          break;
        case 'tan':
          result = tan(num1 * pi / 180);
          lastOperation = 'tan';
          break;
        default:
          result = 0;
      }
    });
  }

  void clearAll() {
    setState(() {
      firstNumber.clear();
      secondNumber.clear();
      result = 0;
      lastOperation = "";
    });
  }

  String _formatResult(double value) {
    if (value == value.toInt()) {
      return value.toInt().toString();
    }
    return value
        .toStringAsFixed(2)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kalkulator"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue[50]!, Colors.purple[50]!],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Result Display
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue[400]!, Colors.purple[400]!],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.3),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          lastOperation,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          _formatResult(result),
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32),

                  // Input Fields
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        TextField(
                          controller: firstNumber,
                          keyboardType: TextInputType.none,
                          focusNode: firstFocus,
                          readOnly: true,
                          onTap: () {
                            setState(() => isFirstNumberActive = true);
                          },
                          decoration: InputDecoration(
                            labelText: "Angka Pertama",
                            prefixIcon: Icon(Icons.numbers),
                            suffixIcon: isFirstNumberActive
                                ? Icon(Icons.edit, color: Colors.blue)
                                : null,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.blue,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        TextField(
                          controller: secondNumber,
                          keyboardType: TextInputType.none,
                          focusNode: secondFocus,
                          readOnly: true,
                          onTap: () {
                            setState(() => isFirstNumberActive = false);
                          },
                          decoration: InputDecoration(
                            labelText: "Angka Kedua",
                            prefixIcon: Icon(Icons.numbers),
                            suffixIcon: !isFirstNumberActive
                                ? Icon(Icons.edit, color: Colors.blue)
                                : null,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.blue,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),

                  // Keypad
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildKeypadRow(['7', '8', '9']),
                        SizedBox(height: 8),
                        _buildKeypadRow(['4', '5', '6']),
                        SizedBox(height: 8),
                        _buildKeypadRow(['1', '2', '3']),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: _buildKeypadButton('.', Colors.grey[700]!),
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: _buildKeypadButton('0', Colors.grey[700]!),
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: deleteLastDigit,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red[400],
                                  padding: EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Icon(Icons.backspace, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),

                  // Operation Buttons
                  Column(
                    children: [
                      // Basic Operations
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildButton('+', Colors.green, '+'),
                          _buildButton('-', Colors.orange, '−'),
                          _buildButton('*', Colors.red, '×'),
                          _buildButton('/', Colors.blue, '÷'),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Power & Trigonometry
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildButton('pow', Colors.indigo, 'xʸ'),
                          _buildButton('sin', Colors.pink, 'sin'),
                          _buildButton('cos', Colors.cyan, 'cos'),
                          _buildButton('tan', Colors.amber, 'tan'),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Clear Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: clearAll,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[600],
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            "Hapus Semua",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildKeypadRow(List<String> numbers) {
    return Row(
      children: numbers.map((num) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: _buildKeypadButton(num, Colors.grey[700]!),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildKeypadButton(String value, Color color) {
    return ElevatedButton(
      onPressed: () {
        if (value == '.') {
          inputDecimal();
        } else {
          inputNumber(value);
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 2,
      ),
      child: Text(
        value,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildButton(String operation, Color color, String label) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: ElevatedButton(
          onPressed: () => hitung(operation),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    firstNumber.dispose();
    secondNumber.dispose();
    firstFocus.dispose();
    secondFocus.dispose();
    super.dispose();
  }
}