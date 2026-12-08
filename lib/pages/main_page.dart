import 'dart:math';
import 'package:flutter/material.dart';

class MainPages extends StatefulWidget {
  const MainPages({super.key});

  @override
  State<MainPages> createState() => _MainPagesState();
}

class _MainPagesState extends State<MainPages> {
  final Random random = Random();

  int number1 = 27;
  int number2 = 30;

  int correct = 1;
  int incorrect = 1;
  int chances = 2;

  void checkAnswer(int selectedNumber) {
    if (chances >= 10) return;

    if (selectedNumber == max(number1, number2)) {
      correct++;
    } else {
      incorrect++;
    }

    setState(() {
      chances++;

      if (chances <= 10) {
        number1 = random.nextInt(100) + 1;
        number2 = random.nextInt(100) + 1;
      }
    });
  }

  void resetQuiz() {
    setState(() {
      number1 = random.nextInt(100) + 1;
      number2 = random.nextInt(100) + 1;
      correct = 0;
      incorrect = 0;
      chances = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text(
          'Number Generator',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Random Number Quiz',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 12),

              Text('Question ${chances + 1} of 10'),

              const SizedBox(height: 35),

              const Text(
                'Click the bigger number',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  numberButton(number1),
                  const Text(
                    'OR',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  numberButton(number2),
                ],
              ),

              const SizedBox(height: 75),

              const Divider(),

              const SizedBox(height: 10),

              const Text(
                'Result',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              Text(
                'Correct: $correct',
                style: const TextStyle(
                  color: Colors.green,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Incorrect: $incorrect',
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 12),

              Text('Chances: $chances / 10'),

              const SizedBox(height: 30),

              OutlinedButton(
                onPressed: resetQuiz,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black,
                  side: const BorderSide(color: Colors.grey),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 12,
                  ),
                ),
                child: const Text('Reset'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget numberButton(int number) {
    return ElevatedButton(
      onPressed: chances >= 10 ? null : () => checkAnswer(number),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF5F0FA),
        foregroundColor: Colors.deepPurple,
        elevation: 0,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(
          horizontal: 25,
          vertical: 8,
        ),
      ),
      child: Text(
        '$number',
        style: const TextStyle(fontSize: 22),
      ),
    );
  }
}