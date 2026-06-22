import 'package:flutter/material.dart';

class WinDialog extends StatelessWidget {
  final int level;
  final String word;
  final int attempts;
  final bool gaveUp;
  final VoidCallback onNext;

  const WinDialog({
    Key? key,
    required this.level,
    required this.word,
    required this.attempts,
    required this.gaveUp,
    required this.onNext,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors:
                gaveUp
                    ? [Colors.orange[100]!, Colors.orange[50]!]
                    : [Colors.teal[100]!, Colors.teal[50]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'LEVEL $level',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 20),
            if (!gaveUp) ...[
              Container(
                height: 60,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text('🎉', style: TextStyle(fontSize: 30)),
                    Text('✨', style: TextStyle(fontSize: 25)),
                    Text('🎊', style: TextStyle(fontSize: 30)),
                    Text('✨', style: TextStyle(fontSize: 25)),
                    Text('🎉', style: TextStyle(fontSize: 30)),
                  ],
                ),
              ),
              SizedBox(height: 10),
            ] else ...[
              Icon(Icons.flag, size: 40, color: Colors.orange[700]),
              SizedBox(height: 10),
            ],
            Text(
              'The word was: ${word.toUpperCase()}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            if (!gaveUp) ...[
              Text(
                'You got the word in $attempts attempts out of 1000',
                style: TextStyle(fontSize: 14, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 5,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  attempts.toString(),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
              ),
            ] else ...[
              Text(
                'Better luck next time!',
                style: TextStyle(fontSize: 14, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
            ],
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  child: Text(
                    'HOME',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    onNext();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: gaveUp ? Colors.orange : Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  ),
                  child: Text(
                    'NEXT',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
