import 'package:flutter/material.dart';
import '../../models/quiz.dart';
import 'question_identifier.dart';

class ResultItem extends StatelessWidget {
  final QuizQuestion question;
  final int questionIndex;
  final int selectedIndex;

  const ResultItem({
    super.key,
    required this.question,
    required this.questionIndex,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    bool answeredCorrect = selectedIndex == question.correctIndex;

    return Card(
      margin: EdgeInsets.symmetric(vertical: 12),
      child: Padding(
        padding: EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                QuestionIdentifier(
                  number: questionIndex + 1,
                  isCorrect: answeredCorrect,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    question.question,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            // OPTIONS DISPLAY
            ...List.generate(question.options.length, (i) {
              final isCorrect = i == question.correctIndex;
              final isSelected = i == selectedIndex;

              Color color = Colors.black;
              if (isCorrect) color = Colors.green;
              if (isSelected && !isCorrect) color = Colors.red;

              return Padding(
                padding: EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  children: [
                    if (isCorrect)
                      Icon(Icons.check, size: 18, color: Colors.black),

                    SizedBox(width: 6),
                    Text(
                      question.options[i],
                      style: TextStyle(
                        color: color,
                        fontWeight: isCorrect
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
