class TipResult {
  final String tip;
  final int similarity;

  TipResult({required this.tip, required this.similarity});

  factory TipResult.fromJson(Map<String, dynamic> json) {
    return TipResult(tip: json['tip'], similarity: json['similarity']);
  }

  Map<String, dynamic> toJson() {
    return {'tip': tip, 'similarity': similarity};
  }
}
