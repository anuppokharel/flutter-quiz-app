// StatelessWidget comes from material.dart
import 'package:flutter/material.dart';

// Custom imports
import 'package:flutter_quiz_app/questions_summary/question_identifier.dart';

// 3rd party import - Google Fonts
import 'package:google_fonts/google_fonts.dart';

// Creating a StatelessWidget class 
class SummaryItem extends StatelessWidget {
  const SummaryItem({super.key, required this.data});

  // Property
  final Map<String, Object> data;

  @override
  Widget build(context) {
    /* Data only exists after the widget is constructed, and build() runs after that, while 
    class fields run before */
    final correctAnswer = data["answer"] == data["user_answer"];
    final currentIndex = data["question_index"];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuestionIdentifier(
            isCorrectAnswer: correctAnswer,
            questionIndex: currentIndex as int,
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  style: GoogleFonts.lato(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.left,
                  data["question"].toString(),
                ),
                SizedBox(height: 5),
                Text(
                  style: TextStyle(
                    color: data["user_answer"] == data["answer"]
                        ? Colors.blueAccent
                        : Color.fromARGB(255, 255, 96, 149),
                  ),
                  textAlign: TextAlign.left,
                  data["user_answer"].toString(),
                ),
                Text(
                  style: TextStyle(color: Colors.blueAccent),
                  "${data["answer"].toString()} ✅",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
