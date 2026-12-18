import 'package:flutter/material.dart';
import 'start_screen.dart';
import 'questions_screen.dart';
import 'package:quiz_app/data/questions.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<StatefulWidget> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List <String> selectedAnswers = [];
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

//Stores the answers the user selecyed from QuestionsScreen
  void chooseAnswer(String answer){
    selectedAnswers.add(answer);  
  
    //Condition for reset after user finishes the quiz 
    if(selectedAnswers.length == questions.length){
      setState(() {
        selectedAnswers=[];
        activeScreen = 'start-screen';
      });
    }

  }

  @override
  Widget build(BuildContext context) {
    Widget currentScreen = StartScreen(switchScreen);

    if (activeScreen == 'questions-screen') {
      currentScreen = QuestionsScreen(onSelectAnswer: chooseAnswer);
    }
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.pinkAccent, Color.fromARGB(255, 255, 192, 203)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),

          child: currentScreen,
        ),
      ),
    );
  }
}
