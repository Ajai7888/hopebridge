class FaceMatchResult {
  final bool isMatch;
  final double confidence;
  final String? matchedRecordId;

  FaceMatchResult({
    required this.isMatch,
    required this.confidence,
    this.matchedRecordId,
  });

  factory FaceMatchResult.fromMap(Map<String, dynamic> map) {
    return FaceMatchResult(
      isMatch: map['isMatch'] ?? false,
      confidence: map['confidence']?.toDouble() ?? 0.0,
      matchedRecordId: map['matchedRecordId'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'isMatch': isMatch,
      'confidence': confidence,
      'matchedRecordId': matchedRecordId,
    };
  }
}
