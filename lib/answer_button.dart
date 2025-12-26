// StatelessWidget including other widgert require material.dart
import 'package:flutter/material.dart';

// Creating a StatelessWidget class 
class AnswerButton extends StatelessWidget {
  // Add constructor function
  const AnswerButton({
    super.key,
    required this.answerText,
    required this.onTap,
  });

  // Add property
  final String answerText;
  final void Function() onTap;

  @override
  Widget build(context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 40),
      ),
      child: Text(answerText, textAlign: TextAlign.center,),
    );
  }
}
