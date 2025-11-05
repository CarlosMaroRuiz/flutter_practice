import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';
import 'package:studyflow/features/flashcards/domain/repositories/flashcards_repository.dart';

class UpdateFlashcardUseCase {
  final FlashcardsRepository repository;

  UpdateFlashcardUseCase({required this.repository});

  Future<void> call(Flashcard flashcard) async {
    return await repository.updateFlashcard(flashcard);
  }
}