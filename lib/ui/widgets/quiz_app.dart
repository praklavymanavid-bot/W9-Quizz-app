import 'package:flutter/material.dart';
import '../screens/welcome_screen.dart';

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Quiz App', home: WelcomeScreen());
  }
}
