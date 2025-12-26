// StatelessWidget comes from material.dart
import 'package:flutter/material.dart';

// Creating a StatelessWidget class 
class QuestionIdentifier extends StatelessWidget {
  // Constructor
  const QuestionIdentifier({super.key, required this.isCorrectAnswer, required this.questionIndex});

  // Properties
  final bool isCorrectAnswer;
  final int questionIndex;

  @override
  Widget build(context) {
    final questionIndexNumber = questionIndex + 1;
    
    return Container(
      height: 30,
      width: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isCorrectAnswer ? Colors.blueAccent : Colors.redAccent,
        borderRadius: BorderRadius.circular(50)
      ),
      child: Text(
        questionIndexNumber.toString(),
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
