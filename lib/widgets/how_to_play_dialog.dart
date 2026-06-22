import 'package:flutter/material.dart';

class HowToPlayDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.grey[900],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'HOW TO PLAY',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 15),
            Text(
              'You have unlimited tries to guess the word. After submitting a word, you will see the relevance to the secret word. The closer to 1, the closer you are!',
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
            SizedBox(height: 20),
            Text(
              'EXAMPLE',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            _buildExampleRow('earth', '5', Colors.green),
            _buildExampleRow('yellow', '300', Colors.orange),
            _buildExampleRow('key', '6200+', Colors.red),
            SizedBox(height: 15),
            _buildExplanation(
              'earth is number 5, because its relevance to the answer is very close',
            ),
            SizedBox(height: 5),
            _buildExplanation(
              'yellow is number 300, because its relevance to the answer is not close',
            ),
            SizedBox(height: 5),
            _buildExplanation(
              'key is number 6200+, because its relevance to the answer is too far',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleRow(String word, String score, Color color) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 2),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(word, style: TextStyle(color: Colors.white)),
          Text(score, style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildExplanation(String text) {
    return Text(text, style: TextStyle(color: Colors.white70, fontSize: 12));
  }
}
