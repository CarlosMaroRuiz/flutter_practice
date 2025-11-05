import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';
import 'package:studyflow/features/flashcards/domain/repositories/flashcards_repository.dart';

class CreateFlashcardUseCase {
  final FlashcardsRepository repository;

  CreateFlashcardUseCase({required this.repository});

  Future<void> call(Flashcard flashcard) async {
    return await repository.createFlashcard(flashcard);
  }
}