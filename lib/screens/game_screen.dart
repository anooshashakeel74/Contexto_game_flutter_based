import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/guess_result.dart';
import '../widgets/guess_item.dart';
import '../widgets/win_dialog.dart';

class GameScreen extends StatefulWidget {
  @override
  _GameScreenState createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final TextEditingController _controller = TextEditingController();
  List<GuessResult> guesses = [];
  int level = 1;
  int attempts = 0;
  bool isLoading = false;
  String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'LEVEL $level',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.bar_chart, color: Colors.black),
            onPressed: () {
              _showStats();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.save, color: Colors.red, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Save similar to find the secret word',
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'type a word',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.teal, width: 2),
                ),
                suffixIcon: IconButton(
                  icon: Icon(Icons.send, color: Colors.teal),
                  onPressed: isLoading ? null : _submitGuess,
                ),
              ),
              onSubmitted: (_) => _submitGuess(),
              enabled: !isLoading,
            ),
          ),
          if (errorMessage != null)
            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.error, color: Colors.red, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      errorMessage!,
                      style: TextStyle(color: Colors.red[700]),
                    ),
                  ),
                ],
              ),
            ),
          if (isLoading)
            Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(color: Colors.teal),
            ),
          Container(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'RELEVANCY',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    fontSize: 16,
                  ),
                ),
                Row(
                  children: [
                    TextButton(
                      onPressed: isLoading ? null : _getTip,
                      child: Text('TIP', style: TextStyle(color: Colors.teal)),
                    ),
                    TextButton(
                      onPressed: isLoading ? null : _giveUp,
                      child: Text(
                        'GIVE UP',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: guesses.length,
              itemBuilder: (context, index) {
                return GuessItem(guess: guesses[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submitGuess() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await ApiService.submitGuess(_controller.text.trim());

      setState(() {
        attempts++;
        guesses.insert(0, result);
        _controller.clear();
        isLoading = false;
      });

      if (result.similarity == 100) {
        _showWinDialog(result.word);
      }
    } catch (e) {
      setState(() {
        errorMessage = e.toString().replaceFirst('Exception: ', '');
        isLoading = false;
      });
    }
  }

  Future<void> _getTip() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final tipResult = await ApiService.getTip();
      setState(() {
        guesses.insert(
          0,
          GuessResult(
            word: '💡 ${tipResult.tip}',
            similarity: tipResult.similarity,
          ),
        );
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString().replaceFirst('Exception: ', '');
        isLoading = false;
      });
    }
  }

  Future<void> _giveUp() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await ApiService.giveUp();
      _showWinDialog(result.word, gaveUp: true);
    } catch (e) {
      setState(() {
        errorMessage = e.toString().replaceFirst('Exception: ', '');
        isLoading = false;
      });
    }
  }

  void _showWinDialog(String word, {bool gaveUp = false}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => WinDialog(
            level: level,
            word: word,
            attempts: attempts,
            gaveUp: gaveUp,
            onNext: _resetGame,
          ),
    );
  }

  void _showStats() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('Statistics'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Level: $level'),
                Text('Attempts: $attempts'),
                Text('Guesses: ${guesses.length}'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Close'),
              ),
            ],
          ),
    );
  }

  void _resetGame() {
    setState(() {
      guesses.clear();
      attempts = 0;
      level++;
      errorMessage = null;
      isLoading = false;
    });
  }
}
