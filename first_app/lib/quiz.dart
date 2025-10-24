import 'package:first_app/questions_screen.dart';
import 'package:first_app/start_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }



}

class _QuizState extends State<Quiz> {

  Widget? activeScreen;

  var activeScreenStr= 'start-screen';
  @override
  void initState() {
    activeScreen =  StartScreen(switchScreen);
    activeScreenStr = 'start-screen';
    super.initState();
  }
  void switchScreen() {
    setState(() {
      activeScreen = const QuestionsScreen();
      activeScreenStr = 'questions-screen';
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return   MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 78, 13, 151),
                Color.fromARGB(255, 107, 15, 168),
              ],
            ),
          ),
          // child: activeScreen,
          child: activeScreenStr == 'start-screen' ? StartScreen(switchScreen) :  const QuestionsScreen(),
        ),
      ),
    );
  }
}