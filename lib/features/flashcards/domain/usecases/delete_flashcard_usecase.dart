import 'package:studyflow/features/flashcards/domain/repositories/flashcards_repository.dart';

class DeleteFlashcardUseCase {
  final FlashcardsRepository repository;

  DeleteFlashcardUseCase({required this.repository});

  Future<void> call(String id) async {
    return await repository.deleteFlashcard(id);
  }
}