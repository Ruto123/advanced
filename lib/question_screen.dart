import 'package:flutter/material.dart';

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
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        Text(
          'What\'s your favorite color?',
          style: TextStyle(color: Colors.white, fontSize: 28),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 30),
        ElevatedButton(onPressed: () {}, child: const Text('Answer 1')),
        SizedBox(height: 30),
        ElevatedButton(onPressed: () {}, child: const Text('Answer 2')),
      ]),
    );
  }
}
