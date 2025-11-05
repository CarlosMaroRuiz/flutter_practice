class Flashcard {
  final String id;
  final String albumId;
  final String title;
  final String question;
  final String answer;
  final int difficulty; // 1 (fácil), 2 (medio), 3 (difícil)
  final int timesReviewed;
  final int timesCorrect;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? lastReviewedAt;

  Flashcard({
    required this.id,
    required this.albumId,
    required this.title,
    required this.question,
    required this.answer,
    this.difficulty = 1,
    this.timesReviewed = 0,
    this.timesCorrect = 0,
    required this.createdAt,
    required this.updatedAt,
    this.lastReviewedAt,
  });


  Flashcard copyWith({
    String? id,
    String? albumId,
    String? title,
    String? question,
    String? answer,
    int? difficulty,
    int? timesReviewed,
    int? timesCorrect,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastReviewedAt,
  }) {
    return Flashcard(
      id: id ?? this.id,
      albumId: albumId ?? this.albumId,
      title: title ?? this.title,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      difficulty: difficulty ?? this.difficulty,
      timesReviewed: timesReviewed ?? this.timesReviewed,
      timesCorrect: timesCorrect ?? this.timesCorrect,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Flashcard &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          albumId == other.albumId &&
          question == other.question;

  @override
  int get hashCode => id.hashCode ^ albumId.hashCode ^ question.hashCode;
}