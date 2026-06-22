import 'package:flutter/material.dart';
import '../models/guess_result.dart';

class GuessItem extends StatelessWidget {
  final GuessResult guess;

  const GuessItem({Key? key, required this.guess}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = _getBackgroundColor(guess.similarity);
    Color textColor = _getTextColor(guess.similarity);

    return Container(
      margin: EdgeInsets.symmetric(vertical: 2),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: backgroundColor.withOpacity(0.3), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              guess.word,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              guess.similarity.toString(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getBackgroundColor(int similarity) {
    if (similarity >= 80) {
      return Colors.green[200]!;
    } else if (similarity >= 60) {
      return Colors.lightGreen[200]!;
    } else if (similarity >= 40) {
      return Colors.yellow[200]!;
    } else if (similarity >= 20) {
      return Colors.orange[200]!;
    } else {
      return Colors.red[100]!;
    }
  }

  Color _getTextColor(int similarity) {
    if (similarity >= 60) {
      return Colors.green[800]!;
    } else if (similarity >= 40) {
      return Colors.orange[800]!;
    } else {
      return Colors.red[800]!;
    }
  }
}
