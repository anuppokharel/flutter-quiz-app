// StatefulWidget including other widgets require material.dart
import 'package:flutter/material.dart';

// Custom widget imports
import 'package:flutter_quiz_app/start_screen.dart';
import 'package:flutter_quiz_app/questions_screen.dart'; 
import 'package:flutter_quiz_app/data/questions.dart';
import 'package:flutter_quiz_app/results_screen.dart';

// Creating a Stateful Widget
class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  /* 
  - You can completely store widgets to a variable since widgets are at the end
  just an object i.e. var activeScreen = StartScreen();

  - '?' after widget basically says widget is either null or a Widget type
  type i.e. Widget? activeScreen;

  So, we have used 3 methods to change the Active Screen:
    - Using initState(): Executed by Flutter when the StatefulWidget's State object is 
      initialized.
      ~ @override
        void initState() {
          super.initState(); -> Managed by Flutter and advised to put above every code
          activeScreen = StartScreen(switchScreen);
        }
    - Using Ternary Expression (Line no. 97)
    - Using If Else (Currently used)
  */

  // Creating a List from a generic type of String, List of Strings basically.
  List<String> selectedAnswers = [];

  var activeScreen = 'start-screen';

  // Doesn't returns anything (i.e. void) but only modifies (i.e. method)
  void questionsScreen() {

    // Notify the framework that the internal state of this object has changed
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  /* A method created to add users answer to the selected answers list and to check 
  if every questions answer is answered or not to move to result screen */
  void chooseAnswer(String answer) {
    // add() is a List method that adds value to the end of the List
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }

  // A method that will reset selected answer list and the active screen
  void mainScreen() {
    setState(() {
      selectedAnswers = [];
      activeScreen = 'start-screen';
    });
  }

  @override
  Widget build(context) {
    /* Creating a screen widget that is gonna show Quiz main screen starting up.
    Passing questions screen argument whenever user clicks Start Quiz button */
    Widget screenWidget = StartScreen(questionsScreen);

    /* "if else" is usually called Conditional Statement | Conditional Control Structure.
    Here, we check if activeScreen is either question screen or result screen to set
    appropriate screen widget. */
    if (activeScreen == 'questions-screen') {
      screenWidget = QuestionsScreen(onSelectAnswer: chooseAnswer);
    } else if (activeScreen == 'results-screen') {
      screenWidget = ResultsScreen(
        chosenAnswers: selectedAnswers,
        restartQuiz: mainScreen,
      );
    }

    return MaterialApp(
      // Scaffold - A structure.
      home: Scaffold(
        body: Container(
          color: Colors.deepPurple,
          // child: activeScreen == 'start-screen'
          //     ? StartScreen(switchScreen)
          //     : QuestionsScreen(),
          child: screenWidget,
        ),
      ),
    );
  }
}
