import 'package:flutter/material.dart';

class QuestionIdentifier extends StatelessWidget {
  final int number;
  final bool isCorrect;

  const QuestionIdentifier({
    super.key,
    required this.number,
    required this.isCorrect,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: isCorrect ? Colors.green : Colors.red,
      child: Text(
        number.toString(),
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}
