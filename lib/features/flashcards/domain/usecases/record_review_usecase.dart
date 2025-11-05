import 'package:studyflow/features/flashcards/domain/repositories/flashcards_repository.dart';

class RecordReviewUseCase {
  final FlashcardsRepository repository;

  RecordReviewUseCase({required this.repository});

  Future<void> call(String flashcardId, bool isCorrect) async {
    return await repository.recordReview(flashcardId, isCorrect);
  }
}