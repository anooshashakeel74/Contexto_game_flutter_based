class GiveUpResult {
  final String word;
  final int similarity;

  GiveUpResult({required this.word, required this.similarity});

  factory GiveUpResult.fromJson(Map<String, dynamic> json) {
    return GiveUpResult(word: json['word'], similarity: json['similarity']);
  }

  Map<String, dynamic> toJson() {
    return {'word': word, 'similarity': similarity};
  }
}
