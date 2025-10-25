import 'package:first_app/answer-button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:first_app/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';
class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});
  final void Function(String answer) onSelectAnswer;
  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}


class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;
   void onAnswerSelected(String answer) {

    widget.onSelectAnswer(answer);

    setState(() {
      currentQuestionIndex++;
    });

   }
  @override
  Widget build(BuildContext context) {
     print('currentQuestionIndex: $currentQuestionIndex');
    final currentQuestion = questions[currentQuestionIndex];
    return  SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(currentQuestion.text,
            style: GoogleFonts.lato(
              color: const Color.fromARGB(255, 201, 153, 251),
              fontSize: 24,
              fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              ),
            const SizedBox(height: 30,),
            ...currentQuestion.shuffledAnswers.map((answer) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: AnswerButton(answer,  () => onAnswerSelected(answer)));
            }),
          ],
        ),
      ),
    );
  }
}