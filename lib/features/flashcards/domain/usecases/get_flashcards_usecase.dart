import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';
import 'package:studyflow/features/flashcards/domain/repositories/flashcards_repository.dart';

class GetFlashcardsUseCase {
  final FlashcardsRepository repository;

  GetFlashcardsUseCase({required this.repository});

  Future<List<Flashcard>> call(String albumId) async {
    return await repository.getFlashcardsByAlbumId(albumId);
  }
}