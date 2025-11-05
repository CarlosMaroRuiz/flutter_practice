import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';
import 'package:studyflow/features/flashcards/domain/repositories/flashcards_repository.dart';

class WatchFlashcardsUseCase {
  final FlashcardsRepository repository;

  WatchFlashcardsUseCase({required this.repository});

  Stream<List<Flashcard>> call(String albumId) {
    return repository.watchFlashcardsByAlbumId(albumId);
  }
}