import 'package:hive/hive.dart';
import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';

part 'flashcard_adapter.g.dart';

@HiveType(typeId: 1)
class FlashcardModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String albumId;

  @HiveField(2)
  String title;

  @HiveField(3)
  String question;

  @HiveField(4)
  String answer;

  @HiveField(5)
  int difficulty; // 1 (fácil), 2 (medio), 3 (difícil)

  @HiveField(6)
  int timesReviewed;

  @HiveField(7)
  int timesCorrect;

  @HiveField(8)
  DateTime createdAt;

  @HiveField(9)
  DateTime updatedAt;

  @HiveField(10)
  DateTime? lastReviewedAt;

  FlashcardModel({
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

  // Convertir modelo de datos a entidad del dominio
  Flashcard toEntity() {
    return Flashcard(
      id: id,
      albumId: albumId,
      title: title,
      question: question,
      answer: answer,
      difficulty: difficulty,
      timesReviewed: timesReviewed,
      timesCorrect: timesCorrect,
      createdAt: createdAt,
      updatedAt: updatedAt,
      lastReviewedAt: lastReviewedAt,
    );
  }

  // Convertir entidad del dominio a modelo de datos
  factory FlashcardModel.fromEntity(Flashcard flashcard) {
    return FlashcardModel(
      id: flashcard.id,
      albumId: flashcard.albumId,
      title: flashcard.title,
      question: flashcard.question,
      answer: flashcard.answer,
      difficulty: flashcard.difficulty,
      timesReviewed: flashcard.timesReviewed,
      timesCorrect: flashcard.timesCorrect,
      createdAt: flashcard.createdAt,
      updatedAt: flashcard.updatedAt,
      lastReviewedAt: flashcard.lastReviewedAt,
    );
  }

  // Copiar con cambios
  FlashcardModel copyWith({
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
    return FlashcardModel(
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
}