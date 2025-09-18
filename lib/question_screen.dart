import 'package:flutter/material.dart';
import 'package:advanced/data/questions.dart';
import 'package:advanced/button.dart';
import 'package:advanced/models/quiz_question.dart';
class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});
  @override
  State<QuestionScreen> createState() {
    return QuestionScreenState();
  }
}

class QuestionScreenState extends State<QuestionScreen> {
  @override
  Widget build(context) {
    final currentQuestion = questions[0];

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
         children: [
          Text(
            currentQuestion.text,
            style: TextStyle(color: Colors.white, fontSize: 28),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30),
        ...currentQuestion.getShuffledAnswers().map((answer){
          return AnswerButton(answerText: answer, onTap: (){});
        })  
          ]),
      ),
    );
  }
}
