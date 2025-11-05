import 'package:hive_flutter/hive_flutter.dart';
import 'package:studyflow/features/flashcards/data/adapters/flashcard_adapter.dart';
import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';

abstract class FlashcardsLocalDataSource {
  Future<List<Flashcard>> getFlashcardsByAlbumId(String albumId);
  Future<Flashcard?> getFlashcardById(String id);
  Future<void> createFlashcard(Flashcard flashcard);
  Future<void> updateFlashcard(Flashcard flashcard);
  Future<void> deleteFlashcard(String id);
  Future<void> recordReview(String flashcardId, bool isCorrect);
  Stream<List<Flashcard>> watchFlashcardsByAlbumId(String albumId);
}

class FlashcardsLocalDataSourceImpl implements FlashcardsLocalDataSource {
  final Box<FlashcardModel> box;

  FlashcardsLocalDataSourceImpl({required this.box});

  @override
  Future<List<Flashcard>> getFlashcardsByAlbumId(String albumId) async {
    try {
      final models = box.values
          .where((flashcard) => flashcard.albumId == albumId)
          .toList();
      return models.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Error al obtener flashcards: $e');
    }
  }

  @override
  Future<Flashcard?> getFlashcardById(String id) async {
    try {
      final model = box.values.firstWhere(
        (flashcard) => flashcard.id == id,
        orElse: () => null as FlashcardModel,
      );
      return model?.toEntity();
    } catch (e) {
      throw Exception('Error al obtener flashcard: $e');
    }
  }

  @override
  Future<void> createFlashcard(Flashcard flashcard) async {
    try {
      final model = FlashcardModel.fromEntity(flashcard);
      await box.add(model);
    } catch (e) {
      throw Exception('Error al crear flashcard: $e');
    }
  }

  @override
  Future<void> updateFlashcard(Flashcard flashcard) async {
    try {
      final index = box.values.toList().indexWhere(
            (item) => item.id == flashcard.id,
          );

      if (index != -1) {
        final model = FlashcardModel.fromEntity(flashcard);
        await box.putAt(index, model);
      } else {
        throw Exception('Flashcard no encontrada');
      }
    } catch (e) {
      throw Exception('Error al actualizar flashcard: $e');
    }
  }

  @override
  Future<void> deleteFlashcard(String id) async {
    try {
      final index = box.values.toList().indexWhere(
            (item) => item.id == id,
          );

      if (index != -1) {
        await box.deleteAt(index);
      } else {
        throw Exception('Flashcard no encontrada');
      }
    } catch (e) {
      throw Exception('Error al eliminar flashcard: $e');
    }
  }

  @override
  Future<void> recordReview(String flashcardId, bool isCorrect) async {
    try {
      final index = box.values.toList().indexWhere(
            (item) => item.id == flashcardId,
          );

      if (index != -1) {
        final model = box.getAt(index)!;
        final updatedModel = model.copyWith(
          timesReviewed: model.timesReviewed + 1,
          timesCorrect: isCorrect ? model.timesCorrect + 1 : model.timesCorrect,
          lastReviewedAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        await box.putAt(index, updatedModel);
      } else {
        throw Exception('Flashcard no encontrada');
      }
    } catch (e) {
      throw Exception('Error al registrar review: $e');
    }
  }

  @override
  Stream<List<Flashcard>> watchFlashcardsByAlbumId(String albumId) {
    try {
      return box.watch().map(
        (_) {
          final models = box.values
              .where((flashcard) => flashcard.albumId == albumId)
              .toList();
          return models.map((model) => model.toEntity()).toList();
        },
      );
    } catch (e) {
      throw Exception('Error al escuchar flashcards: $e');
    }
  }
}