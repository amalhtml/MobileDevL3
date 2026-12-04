import 'package:quiz_app/model/quiz_question_model.dart';

const questions = [
  QuizQuestionModel(
    'What are the main building blocks of Flutter?',
    [
      'Widgets', 
      'Components', 
      'Blocks', 
      'Functions'
    ],
  ),
  QuizQuestionModel(
    'How are Flutter UIs built?',
    [
      'By combining widgets in a widget tree', 
      'By combining components in a component tree', 
      'By combining blocks in a block tree', 
      'By combining functions in a function tree'
    ],
  ),
  QuizQuestionModel(
    'What\'s the purpose of a StatefulWidget in Flutter?',
    [
      'To create a widget that can change its state over time', 
      'To create a widget that cannot change its state over time', 
      'To create a widget that is always visible on the screen', 
      'To create a widget that is always hidden on the screen'
    ],
  ),

  QuizQuestionModel(
    'Which widget should you try to use more often in Flutter, StatefulWidget or StatelessWidget?',
    [
      'StatelessWidget', 
      'StatefulWidget', 
      'Both are equally important', 
      'Neither is important'
    ],
  ),
  QuizQuestionModel(
    'What happens if you change data in a StatelessWidget?',
    [
      'The widget will not rebuild and the UI will not update', 
      'The widget will rebuild and the UI will update', 
      'The widget will throw an error', 
      'The widget will crash the app'
    ],
  ),


];