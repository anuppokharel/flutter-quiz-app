// StatefulWidget including other widgert require material.dart
import 'package:flutter/material.dart';

// 3rd party import - Google Fonts
import 'package:google_fonts/google_fonts.dart';

// Custom widget imports
import 'package:flutter_quiz_app/answer_button.dart';
import 'package:flutter_quiz_app/data/questions.dart';

// Creating a StatefulWidget class
class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});

  /* Variable (property/field) that holds a callback function. Property stores data, here
  the data happens to be function type. Don't confuse it with method, method got function body. 
  onSelectAnswer came from quiz.dart file */
  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

// Private class containing state, logics
class _QuestionsScreenState extends State<QuestionsScreen> {
  // Current question index is 0 and its value is gonna be changed so, we set keyword var type
  var currentQuestionIndex = 0;

  void answerQuestion(String selectedAnswer) {
    // Can access properties (variable) of Widget class using widget.
    widget.onSelectAnswer(selectedAnswer);

    // Notify the framework that the internal state of this object has changed
    setState(() {
      /* "+=" tells Dart that you want to set this variable equal to its current value + 1
      i.e. currentQuestionIndex += 1; OR */
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(context) {
    /* Accessing the current question using the current question index.
    questions is List of quiz questions */
    final currentQuestion = questions[currentQuestionIndex];

    return SizedBox(
      width: double.infinity, // Use as much space as possible
      child: Container(
        margin: EdgeInsets.all(30), // Apply margin to both vertical and horizontal sides
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentQuestion.text,
              style: GoogleFonts.lato(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 25),
            /* "..." = spreading list values, since this column children only expects list
            of widgets i.e. widget, widget, widget but not another lists of widget i.e. 
            [widget, widget, widget] we use spread operator to spread the widgets from 
            the list. ".map()" takes a list , changes each item, and gives you a new iterable
            lists.
            getShuffledAnswers() is a method we created in questions.dart that gives us
            Shuffled list of the answers */
            ...currentQuestion.getShuffledAnswers().map((answer) {
              return AnswerButton(
                answerText: answer,
                onTap: () {
                  answerQuestion(answer);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
