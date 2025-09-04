import 'package:flutter/material.dart';
import 'package:advanced/start.dart';
import 'package:advanced/question_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
// method 1 of screen switching
//   Widget? activeScreen ;

// @override
//   void initState() {
//   activeScreen=  StartScreen(switchScreen);
//     super.initState();
//   }
//   void switchScreen() {
//     setState(() {
//       activeScreen = const QuestionScreen();
//     });
//   }
// method 2 of screen switching
  var activeScreen = 'start-screen';
  void switchScreen() {
    setState(() {
      activeScreen = 'question-screen';
    });
  }

  @override
  Widget build(BuildContext context) {
    // method 2 of ternary expression
    // Widget screenWidget = StartScreen(switchScreen);
    // if (activeScreen == 'question-screen') {
    //   screenWidget = const QuestionScreen();
    // }
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.purple,
                Colors.deepPurple,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
              // method 1 of ternary expression,
          child: activeScreen == 'start-screen'
              ? StartScreen(switchScreen)
              : const QuestionScreen()
          // method 2 of ternary expression
          // child: screenWidget,
        ),
      ),
    );
  }
}
