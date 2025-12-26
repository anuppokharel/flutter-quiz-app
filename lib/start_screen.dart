// StatelessWidget including other widgets require material.dart
import 'package:flutter/material.dart';

// 3rd party import - Google Fonts
import 'package:google_fonts/google_fonts.dart';

// Creating a Stateless Class
class StartScreen extends StatelessWidget {
  const StartScreen(this.questionsScreen, {super.key});

  /* We recieve a function to change to question screen as an argument so we define a 
  property whose type is function and is called questionsScreen and add it to the 
  parameter this class recieve in the constructor function.
  This property whose type is a function doesn't return anything so its void and this 
  property function doesn't have need any parameters so we place a empty () after it. 
  Its final since once its arrived its value won't be changed.
  Clear confusion:
  final - property/field (cannot be reassigned)
  void Function() - type of the property (here function with no return type, and no parameter)
  questionsScreen - name of the property
  */
  final void Function() questionsScreen;

  @override
  Widget build(context) {
    return Center( // Creates a widget that centers its child
      child: Column(
        /* Main axis for column is vertical line. MainAxisSize.min ensures it only takes
        required space */
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            "assets/images/quiz-logo.png",
            width: 300,
            color: const Color.fromARGB(125, 255, 255, 255),
          ),
          SizedBox(height: 75),
          Text(
            style: GoogleFonts.lato(color: Colors.white, fontSize: 25),
            "Learn Flutter the fun way!",
          ),
          SizedBox(height: 20),
          OutlinedButton.icon(
            // Once start quiz button gets pressed. We are redirected to Question Screen
            onPressed: questionsScreen,
            style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
            icon: Icon(Icons.arrow_right_alt),
            label: Text("Start Quiz"),
          ),
        ],
      ),
    );
  }
}
