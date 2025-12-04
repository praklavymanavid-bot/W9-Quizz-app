import 'package:flutter/material.dart';
import '../../data/questions_data.dart';
import 'result_screen.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  final List<int> _selectedIndices = [];
  int _current = 0;
  int _score = 0;

  void _selectOption(int index) {
    setState(() {
      // Store the selected answer for this question
      if (_selectedIndices.length <= _current) {
        _selectedIndices.add(index);
      } else {
        _selectedIndices[_current] = index;
      }

      // score update
      if (index == sampleQuestions[_current].correctIndex) {
        _score++;
      }

      // move to next question or result
      if (_current < sampleQuestions.length - 1) {
        _current++;
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => ResultScreen(
              questions: sampleQuestions,
              selectedIndices: _selectedIndices,
              score: _score,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = sampleQuestions[_current]; // 🔥 FIXED — define q here

    return Scaffold(
      backgroundColor: Colors.blue,
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              q.question,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 24),

            // --- OPTIONS ---
            ...List.generate(q.options.length, (i) {
              final optionText = q.options[i];
              return Padding(
                padding: EdgeInsets.only(bottom: 12.0),
                child: GestureDetector(
                  onTap: () => _selectOption(i),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 6),
                      ],
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 12),
                        Expanded(
                          child: Center(
                            child: Text(
                              optionText,
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
