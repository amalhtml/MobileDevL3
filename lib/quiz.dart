import 'package:flutter/material.dart';

// TODO: Make the widget into stateful widget
class Quiz extends StatelessWidget {
  const Quiz({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient:LinearGradient(
              colors:[ Colors.pinkAccent, Color.fromARGB(255, 255, 192, 203)],
              begin:Alignment.topCenter,
              end:Alignment.bottomCenter,
          ),
          ),

          // TODO: Separate this section into its own widget
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children:[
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
                OutlinedButton.icon(onPressed: () {}, 
                  // TODO: Make this button navigate to another screen when pressed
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
          )
        ),
        ),
    );
  }
}