import 'package:studyflow/features/flashcards/data/datasources/flashcards_local_datasource.dart';
import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';
import 'package:studyflow/features/flashcards/domain/repositories/flashcards_repository.dart';

class FlashcardsRepositoryImpl implements FlashcardsRepository {
  final FlashcardsLocalDataSource localDataSource;

  FlashcardsRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Flashcard>> getFlashcardsByAlbumId(String albumId) async {
    return await localDataSource.getFlashcardsByAlbumId(albumId);
  }

  @override
  Future<Flashcard?> getFlashcardById(String id) async {
    return await localDataSource.getFlashcardById(id);
  }

  @override
  Future<void> createFlashcard(Flashcard flashcard) async {
    return await localDataSource.createFlashcard(flashcard);
  }

  @override
  Future<void> updateFlashcard(Flashcard flashcard) async {
    return await localDataSource.updateFlashcard(flashcard);
  }

  @override
  Future<void> deleteFlashcard(String id) async {
    return await localDataSource.deleteFlashcard(id);
  }

  @override
  Future<void> recordReview(String flashcardId, bool isCorrect) async {
    return await localDataSource.recordReview(flashcardId, isCorrect);
  }

  @override
  Stream<List<Flashcard>> watchFlashcardsByAlbumId(String albumId) {
    return localDataSource.watchFlashcardsByAlbumId(albumId);
  }
}
