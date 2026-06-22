import 'package:flutter/material.dart';

class Helpers {
  static Color getSimilarityColor(int similarity) {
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

  static Color getSimilarityTextColor(int similarity) {
    if (similarity >= 60) {
      return Colors.green[800]!;
    } else if (similarity >= 40) {
      return Colors.orange[800]!;
    } else {
      return Colors.red[800]!;
    }
  }

  static String getSimilarityMessage(int similarity) {
    if (similarity >= 90) {
      return 'Very close!';
    } else if (similarity >= 70) {
      return 'Getting warmer!';
    } else if (similarity >= 50) {
      return 'On the right track!';
    } else if (similarity >= 30) {
      return 'Keep trying!';
    } else {
      return 'Not quite there yet!';
    }
  }

  static void showSnackBar(
    BuildContext context,
    String message, {
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.teal,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
