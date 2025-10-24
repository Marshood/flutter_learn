import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz,{super.key });


  final void Function() startQuiz;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/quiz-logo.png', width: 250, height: 250,color: Color.fromARGB(255, 237, 223, 252),),
          SizedBox(height: 80),
          Text(
            'Learn Flutter the fun way!',
            style: TextStyle(
              color: Color.fromARGB(255, 237, 223, 252),
              fontSize: 24,
            ),
          ),
          SizedBox(height: 80), 
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.white),
              textStyle: TextStyle(fontSize: 24),
              padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
            ),
            // ignore: avoid_print
            // onPressed: () => print('Start Quiz!'),
            onPressed: startQuiz,
            icon: Icon(Icons.play_arrow),
            label: Text('Start Quiz'),
          ),
        ],
      ),
    );
  }
}
