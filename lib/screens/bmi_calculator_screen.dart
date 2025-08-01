import 'package:flutter/material.dart';
import '../models/bmi_model.dart';
import '../widgets/input_card.dart';
import '../widgets/result_card.dart';
import '../widgets/custom_button.dart';
import '../widgets/gender_card.dart';

class BMICalculatorScreen extends StatefulWidget {
  const BMICalculatorScreen({Key? key}) : super(key: key);

  @override
  State<BMICalculatorScreen> createState() => _BMICalculatorScreenState();
}

class _BMICalculatorScreenState extends State<BMICalculatorScreen> {
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  BMIModel? _bmiResult;
  Gender _selectedGender = Gender.male;

  void _calculateBMI() {
    if (_weightController.text.isEmpty || _heightController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mohon isi berat badan dan tinggi badan'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      double weight = double.parse(_weightController.text);
      double height = double.parse(_heightController.text) / 100; // Convert cm to m

      if (weight <= 0 || height <= 0) {
        throw const FormatException('Invalid input');
      }

      setState(() {
        _bmiResult = BMIModel.calculate(weight, height, _selectedGender);
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mohon masukkan angka yang valid'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _resetCalculator() {
    setState(() {
      _weightController.clear();
      _heightController.clear();
      _bmiResult = null;
      _selectedGender = Gender.male;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Kalkulator BMI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.teal, Colors.tealAccent],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        // Gender Selection
                        GenderCard(
                          selectedGender: _selectedGender,
                          onGenderChanged: (gender) {
                            setState(() {
                              _selectedGender = gender;
                              // Recalculate if result exists
                              if (_bmiResult != null) {
                                _calculateBMI();
                              }
                            });
                          },
                        ),
                        const SizedBox(height: 20),
                        // Weight and Height Input
                        Row(
                          children: [
                            Expanded(
                              child: InputCard(
                                title: 'Berat Badan (kg)',
                                child: TextField(
                                  controller: _weightController,
                                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: '0',
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: InputCard(
                                title: 'Tinggi (cm)',
                                child: TextField(
                                  controller: _heightController,
                                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: '0',
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        if (_bmiResult != null) ...[
                          ResultCard(bmiResult: _bmiResult!),
                          const SizedBox(height: 20),
                        ],
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    children: [
                      CustomButton(
                        text: 'Hitung BMI',
                        onPressed: _calculateBMI,
                        backgroundColor: Colors.white,
                        textColor: Colors.teal,
                      ),
                      if (_bmiResult != null) ...[
                        const SizedBox(height: 10),
                        CustomButton(
                          text: 'Reset',
                          onPressed: _resetCalculator,
                          backgroundColor: Colors.white.withOpacity(0.2),
                          textColor: Colors.white,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }
}