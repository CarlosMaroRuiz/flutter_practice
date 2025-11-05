import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';

abstract class FlashcardsRepository {
  Future<List<Flashcard>> getFlashcardsByAlbumId(String albumId);
  Future<Flashcard?> getFlashcardById(String id);
  Future<void> createFlashcard(Flashcard flashcard);
  Future<void> updateFlashcard(Flashcard flashcard);
  Future<void> deleteFlashcard(String id);
  Future<void> recordReview(String flashcardId, bool isCorrect);
  Stream<List<Flashcard>> watchFlashcardsByAlbumId(String albumId);
}