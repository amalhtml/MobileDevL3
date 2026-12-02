import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget{
  StartScreen(this.startQuiz,{super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context){
    return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children:[
                //Starting image screen
                Image.asset('assets/images/quiz-logo.png',
                width: 300,
            ), //Image.asset
                
                const SizedBox(height: 50),

                //Quiz App Title
                const Text ("Flutter Quiz App", 
                style: TextStyle(color: Color.fromARGB(255, 255, 0, 157), fontSize:24)
                ),
                 const SizedBox(height: 20),

                 // Button to start the quiz
                OutlinedButton.icon(
                  onPressed: (){ 
                    startQuiz();
                  }, 
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 255, 0, 157),
                  side: const BorderSide(width:2,color: Color.fromARGB(255, 255, 7, 143)),
                ),
                icon: const Icon(Icons.arrow_right_alt),
                label :const Text("Start Quiz"),
                iconAlignment: IconAlignment.end,
                ),

              ],
            ),
    );
  }
}