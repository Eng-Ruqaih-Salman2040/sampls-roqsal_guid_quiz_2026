import 'package:flutter/material.dart';
import 'package:html_unescape/html_unescape.dart';

class QuizOption extends StatelessWidget {
  final int index;
  final int selectedAnswer;
  final String answer;

  const QuizOption({
    Key? key,
    required this.index,
    required this.selectedAnswer,
    required this.answer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    bool isSelected = selectedAnswer == index;

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? theme.primaryColor : Colors.white,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(180),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              HtmlUnescape().convert(answer),
              style: TextStyle(
                color: isSelected ? theme.primaryColor : Colors.white,
                fontSize: 16,
              ),
            ),
          ),
          Icon(
            isSelected ? Icons.check_circle_outline : Icons.circle_outlined,
            color: isSelected ? theme.primaryColor : Colors.white,
          ),
        ],
      ),
    );
  }
}
