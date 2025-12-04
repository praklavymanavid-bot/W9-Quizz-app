import 'package:flutter/material.dart';
import '../../models/quiz.dart';
import '../../data/history_storage.dart';
import '../widgets/result_item.dart';

class ResultScreen extends StatefulWidget {
  final List<QuizQuestion> questions;
  final List<int> selectedIndices;
  final int score;

  const ResultScreen({
    super.key,
    required this.questions,
    required this.selectedIndices,
    required this.score,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  void initState() {
    super.initState();
    HistoryStorage.addScore(widget.score, widget.questions.length);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff2196F3),
      body: Padding(
        padding: EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "You answered ${widget.score} on ${widget.questions.length} !",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 18),

            Expanded(
              child: ListView.builder(
                itemCount: widget.questions.length,
                itemBuilder: (context, idx) {
                  return ResultItem(
                    question: widget.questions[idx],
                    questionIndex: idx,
                    selectedIndex: widget.selectedIndices[idx],
                  );
                },
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // back to welcome screen
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
              child: Text("Restart Quiz"),
            ),
          ],
        ),
      ),
    );
  }
}
