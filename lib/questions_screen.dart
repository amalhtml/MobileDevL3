import 'package:flutter/material.dart';
import 'package:quiz_app/answer_button.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';


class QuestionsScreen extends StatefulWidget {
  QuestionsScreen({super.key, required this.onSelectAnswer});

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }

  final void Function (String answer) onSelectAnswer;
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  //This tracks the current question the user is on
  var currentQuestionNumber=0;

  //This increments the current question number when the user answers a question
  void answerQuestion(String selectedAnswer) { 
    widget.onSelectAnswer(selectedAnswer);
    setState(() {         
      currentQuestionNumber++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // cuttentQuestion is the current question the user is on, which is determined by the currentQuestionNumber variable. The questions list is imported from the questions.dart file, which contains all the quiz questions.
    final currentQuestion = questions[currentQuestionNumber];

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,

        //shift+alt+f to format the code
        children: [
          Text(
            currentQuestion.questions,
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          ...currentQuestion.getShuffledAnswers().map((answer) {
            return AnswerButton(
              answerText: answer,
              onTap:() { 
                answerQuestion(answer);
              },
          );
          }),
        ],
      ),
    );
  }
}
