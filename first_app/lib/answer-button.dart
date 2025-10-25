import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton(this.answerText, this.onTapAnswer, {super.key});

  final String answerText;
  final VoidCallback onTapAnswer;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        print('object: $answerText');
        onTapAnswer();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 33, 1, 95),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 40,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),
      ),
      child: Text(
        answerText,
        style: GoogleFonts.lato(
              color: const Color.fromARGB(255, 201, 153, 251),
              // fontSize: 24,
              // fontWeight: FontWeight.bold,
              ),
        textAlign: TextAlign.center,
      ),
    );
  }
} 