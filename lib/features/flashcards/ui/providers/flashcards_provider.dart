import 'package:flutter/material.dart';
import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';
import 'package:studyflow/features/flashcards/domain/repositories/flashcards_repository.dart';
import 'package:studyflow/features/flashcards/domain/usecases/create_flashcard_usecase.dart';
import 'package:studyflow/features/flashcards/domain/usecases/delete_flashcard_usecase.dart';
import 'package:studyflow/features/flashcards/domain/usecases/get_flashcards_usecase.dart';
import 'package:studyflow/features/flashcards/domain/usecases/record_review_usecase.dart';
import 'package:studyflow/features/flashcards/domain/usecases/update_flashcard_usecase.dart';
import 'package:studyflow/features/flashcards/domain/usecases/watch_flashcards_usecase.dart';

enum FlashcardsState { initial, loading, success, error }

class FlashcardsProvider extends ChangeNotifier {
  // Dependencias
  final FlashcardsRepository repository;

  // Use Cases
  late final GetFlashcardsUseCase _getFlashcardsUseCase;
  late final CreateFlashcardUseCase _createFlashcardUseCase;
  late final UpdateFlashcardUseCase _updateFlashcardUseCase;
  late final DeleteFlashcardUseCase _deleteFlashcardUseCase;
  late final RecordReviewUseCase _recordReviewUseCase;
  late final WatchFlashcardsUseCase _watchFlashcardsUseCase;

  // Estado
  FlashcardsState _state = FlashcardsState.initial;
  List<Flashcard> _flashcards = [];
  String? _errorMessage;
  int _currentFlashcardIndex = 0;
  bool _isFlipped = false;

  FlashcardsProvider({required this.repository}) {
    _initializeUseCases();
  }

  // ============ GETTERS ============
  FlashcardsState get state => _state;
  List<Flashcard> get flashcards => _flashcards;
  String? get errorMessage => _errorMessage;
  
  bool get isLoading => _state == FlashcardsState.loading;
  bool get isSuccess => _state == FlashcardsState.success;
  bool get isError => _state == FlashcardsState.error;
  bool get isEmpty => _flashcards.isEmpty;

  int get currentFlashcardIndex => _currentFlashcardIndex;
  Flashcard? get currentFlashcard => 
    _currentFlashcardIndex < _flashcards.length 
      ? _flashcards[_currentFlashcardIndex] 
      : null;

  bool get isFlipped => _isFlipped;
  bool get isLastFlashcard => _currentFlashcardIndex == _flashcards.length - 1;
  bool get isFirstFlashcard => _currentFlashcardIndex == 0;
  
  int get totalFlashcards => _flashcards.length;
  double get progress => isEmpty ? 0 : (_currentFlashcardIndex + 1) / totalFlashcards;

  // ============ INICIALIZACIÓN ============
  void _initializeUseCases() {
    _getFlashcardsUseCase = GetFlashcardsUseCase(repository: repository);
    _createFlashcardUseCase = CreateFlashcardUseCase(repository: repository);
    _updateFlashcardUseCase = UpdateFlashcardUseCase(repository: repository);
    _deleteFlashcardUseCase = DeleteFlashcardUseCase(repository: repository);
    _recordReviewUseCase = RecordReviewUseCase(repository: repository);
    _watchFlashcardsUseCase = WatchFlashcardsUseCase(repository: repository);
  }

  // ============ MÉTODOS PÚBLICOS ============

  /// Obtener flashcards de un álbum
  Future<void> loadFlashcards(String albumId) async {
    try {
      _state = FlashcardsState.loading;
      notifyListeners();

      _flashcards = await _getFlashcardsUseCase.call(albumId);
      _currentFlashcardIndex = 0;
      _isFlipped = false;

      _state = FlashcardsState.success;
      _errorMessage = null;
    } catch (e) {
      _state = FlashcardsState.error;
      _errorMessage = e.toString();
      _flashcards = [];
    }
    notifyListeners();
  }

  /// Crear una nueva flashcard
  Future<void> createFlashcard({
    required String albumId,
    required String title,
    required String question,
    required String answer,
    int difficulty = 1,
  }) async {
    try {
      final newFlashcard = Flashcard(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        albumId: albumId,
        title: title,
        question: question,
        answer: answer,
        difficulty: difficulty,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _createFlashcardUseCase.call(newFlashcard);
      await loadFlashcards(albumId); // Recargar lista
    } catch (e) {
      _errorMessage = 'Error al crear flashcard: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Actualizar una flashcard
  Future<void> updateFlashcard({
    required Flashcard flashcard,
    String? newTitle,
    String? newQuestion,
    String? newAnswer,
    int? newDifficulty,
  }) async {
    try {
      final updatedFlashcard = flashcard.copyWith(
        title: newTitle ?? flashcard.title,
        question: newQuestion ?? flashcard.question,
        answer: newAnswer ?? flashcard.answer,
        difficulty: newDifficulty ?? flashcard.difficulty,
        updatedAt: DateTime.now(),
      );

      await _updateFlashcardUseCase.call(updatedFlashcard);
      await loadFlashcards(flashcard.albumId);
    } catch (e) {
      _errorMessage = 'Error al actualizar flashcard: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Eliminar una flashcard
  Future<void> deleteFlashcard(String flashcardId, String albumId) async {
    try {
      await _deleteFlashcardUseCase.call(flashcardId);
      _flashcards.removeWhere((fc) => fc.id == flashcardId);
      
      // Ajustar índice si es necesario
      if (_currentFlashcardIndex >= _flashcards.length && _flashcards.isNotEmpty) {
        _currentFlashcardIndex = _flashcards.length - 1;
      }
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al eliminar flashcard: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Registrar revisión de flashcard
  Future<void> recordReview(bool isCorrect) async {
    if (currentFlashcard == null) return;

    try {
      await _recordReviewUseCase.call(currentFlashcard!.id, isCorrect);
      // Actualizar datos locales
      _flashcards[_currentFlashcardIndex] = currentFlashcard!.copyWith(
        timesReviewed: currentFlashcard!.timesReviewed + 1,
        timesCorrect: isCorrect 
          ? currentFlashcard!.timesCorrect + 1 
          : currentFlashcard!.timesCorrect,
        lastReviewedAt: DateTime.now(),
      );
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al registrar revisión: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Volcar flashcard (flip animation)
  void toggleFlashcard() {
    _isFlipped = !_isFlipped;
    notifyListeners();
  }

  /// Siguiente flashcard
  void nextFlashcard() {
    if (!isLastFlashcard) {
      _currentFlashcardIndex++;
      _isFlipped = false;
      notifyListeners();
    }
  }

  /// Flashcard anterior
  void previousFlashcard() {
    if (!isFirstFlashcard) {
      _currentFlashcardIndex--;
      _isFlipped = false;
      notifyListeners();
    }
  }

  /// Ir a una flashcard específica
  void goToFlashcard(int index) {
    if (index >= 0 && index < _flashcards.length) {
      _currentFlashcardIndex = index;
      _isFlipped = false;
      notifyListeners();
    }
  }

  /// Escuchar cambios en tiempo real
  Stream<List<Flashcard>> watchFlashcards(String albumId) {
    return _watchFlashcardsUseCase.call(albumId);
  }

  /// Obtener estadísticas
  Map<String, dynamic> getStatistics() {
    if (_flashcards.isEmpty) {
      return {
        'total': 0,
        'reviewed': 0,
        'correctRate': 0.0,
        'averageDifficulty': 0.0,
      };
    }

    final reviewed = _flashcards.where((fc) => fc.timesReviewed > 0).length;
    final totalCorrect = _flashcards.fold<int>(0, (sum, fc) => sum + fc.timesCorrect);
    final totalReviewed = _flashcards.fold<int>(0, (sum, fc) => sum + fc.timesReviewed);
    final correctRate = totalReviewed > 0 ? (totalCorrect / totalReviewed) * 100 : 0.0;
    final avgDifficulty = _flashcards.fold<double>(0, (sum, fc) => sum + fc.difficulty) / _flashcards.length;

    return {
      'total': _flashcards.length,
      'reviewed': reviewed,
      'correctRate': correctRate,
      'averageDifficulty': avgDifficulty,
    };
  }

  /// Limpiar errores
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Reinicializar estado
  void reset() {
    _state = FlashcardsState.initial;
    _flashcards = [];
    _errorMessage = null;
    _currentFlashcardIndex = 0;
    _isFlipped = false;
    notifyListeners();
  }
}