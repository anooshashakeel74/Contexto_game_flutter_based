class GuessResult {
  final String word;
  final int similarity;

  GuessResult({required this.word, required this.similarity});

  factory GuessResult.fromJson(Map<String, dynamic> json) {
    return GuessResult(word: json['word'], similarity: json['similarity']);
  }

  Map<String, dynamic> toJson() {
    return {'word': word, 'similarity': similarity};
  }
}
