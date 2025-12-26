// StatefulWidget including other widgets require material.dart
import 'package:flutter/material.dart';

// Custom widget imports
import 'package:flutter_quiz_app/data/questions.dart';
import 'package:flutter_quiz_app/questions_summary/questions_summary.dart';

// 3rd party import - Google Fonts
import 'package:google_fonts/google_fonts.dart';

// Creating a StatelessWidget class 
class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key, required this.chosenAnswers, required this.restartQuiz});

  final List<String> chosenAnswers;

  /* My method. You need to add anonymous function as its a callback function.
  i.e. final Function restartQuiz; */

  /* Lecturer method. Why is it correct? Cause this way of creating a function tells Dart that
  this function doesn't return anything (void) and expects no argument. */
  final void Function() restartQuiz;

  /* Method, why? Cause it got function body! "< >" - Generics, lets us define type.
  A list where each item is a map with String keys and Object values. This is a function 
  returning a nested generic collection. */
  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    // for loop is also called Iteration Statement | Looping Control Statement
    for (var i = 0; i < chosenAnswers.length; i++) {
      // loop body
      summary.add({
        "question_index": i,
        "question": questions[i].text,
        "answer": questions[i].answers[0],
        "user_answer": chosenAnswers[i],
      });
    }

    return summary;
  }

  @override
  Widget build(context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;

    /* .where() is a method used to filter datas. It only keeps matching data and removes 
    everything else. It returns Iterable, not List. Iterable are collection of values or 
    "elements" that can be accessed sequentially. List is a collection that store items 
    in memory */
    final numCorrectQuestions = summaryData.where((data) {
      return data["user_answer"] == data["answer"];
    }).length;

    return SizedBox(
      // Ensures it uses as much as space as possible
      width: double.infinity,
      child: Container(
        // Sets margin both vertically and horizontally
        margin: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              textAlign: TextAlign.center,
              style: GoogleFonts.lato(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              "You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!",
            ),
            SizedBox(height: 30),
            QuestionsSummary(summaryData),
            SizedBox(height: 30),
            TextButton.icon(
              onPressed: restartQuiz,
              icon: Icon(Icons.replay),
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              label: Text(style: GoogleFonts.lato(), "Restart Quiz!"),
            ),
          ],
        ),
      ),
    );
  }
}
