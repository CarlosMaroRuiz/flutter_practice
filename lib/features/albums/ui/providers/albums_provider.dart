import 'package:flutter/material.dart';
import 'package:studyflow/features/albums/domain/entities/album.dart';
import 'package:studyflow/features/albums/domain/repositories/albums_repository.dart';
import 'package:studyflow/features/albums/domain/usecases/create_album_usecase.dart';
import 'package:studyflow/features/albums/domain/usecases/delete_album_usecase.dart';
import 'package:studyflow/features/albums/domain/usecases/get_albums_usecase.dart';
import 'package:studyflow/features/albums/domain/usecases/update_album_usecase.dart';
import 'package:studyflow/features/albums/domain/usecases/watch_albums_usecase.dart';

enum AlbumsState { initial, loading, success, error }

class AlbumsProvider extends ChangeNotifier {
  // Dependencias
  final AlbumsRepository repository;

  // Use Cases
  late final GetAlbumsUseCase _getAlbumsUseCase;
  late final CreateAlbumUseCase _createAlbumUseCase;
  late final UpdateAlbumUseCase _updateAlbumUseCase;
  late final DeleteAlbumUseCase _deleteAlbumUseCase;
  late final WatchAlbumsUseCase _watchAlbumsUseCase;

  // Estado
  AlbumsState _state = AlbumsState.initial;
  List<Album> _albums = [];
  String? _errorMessage;

  AlbumsProvider({required this.repository}) {
    _initializeUseCases();
  }

  // ============ GETTERS ============
  AlbumsState get state => _state;
  List<Album> get albums => _albums;
  String? get errorMessage => _errorMessage;
  
  bool get isLoading => _state == AlbumsState.loading;
  bool get isSuccess => _state == AlbumsState.success;
  bool get isError => _state == AlbumsState.error;
  bool get isEmpty => _albums.isEmpty;

  // ============ INICIALIZACIÓN ============
  void _initializeUseCases() {
    _getAlbumsUseCase = GetAlbumsUseCase(repository: repository);
    _createAlbumUseCase = CreateAlbumUseCase(repository: repository);
    _updateAlbumUseCase = UpdateAlbumUseCase(repository: repository);
    _deleteAlbumUseCase = DeleteAlbumUseCase(repository: repository);
    _watchAlbumsUseCase = WatchAlbumsUseCase(repository: repository);
  }

  // ============ MÉTODOS PÚBLICOS ============

  /// Obtener todos los álbumes
  Future<void> loadAlbums() async {
    try {
      _state = AlbumsState.loading;
      notifyListeners();

      _albums = await _getAlbumsUseCase.call();

      _state = AlbumsState.success;
      _errorMessage = null;
    } catch (e) {
      _state = AlbumsState.error;
      _errorMessage = e.toString();
      _albums = [];
    }
    notifyListeners();
  }

  /// Crear un nuevo álbum
  Future<void> createAlbum({
    required String name,
    required int colorValue,
  }) async {
    try {
      final newAlbum = Album(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        colorValue: colorValue,
        flashcardCount: 0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _createAlbumUseCase.call(newAlbum);
      await loadAlbums(); // Recargar lista
    } catch (e) {
      _errorMessage = 'Error al crear álbum: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Actualizar un álbum
  Future<void> updateAlbum({
    required Album album,
    String? newName,
    int? newColor,
  }) async {
    try {
      final updatedAlbum = album.copyWith(
        name: newName ?? album.name,
        colorValue: newColor ?? album.colorValue,
        updatedAt: DateTime.now(),
      );

      await _updateAlbumUseCase.call(updatedAlbum);
      await loadAlbums(); // Recargar lista
    } catch (e) {
      _errorMessage = 'Error al actualizar álbum: ${e.toString()}';
      notifyListeners();
    }
  }

  /// ✅ Actualizar contador de flashcards del álbum
  Future<void> updateAlbumFlashcardCount(String albumId, int count) async {
    try {
      final album = getAlbumById(albumId);
      if (album != null) {
        final updatedAlbum = album.copyWith(
          flashcardCount: count,
          updatedAt: DateTime.now(),
        );
        await _updateAlbumUseCase.call(updatedAlbum);
        await loadAlbums(); // Recargar
      }
    } catch (e) {
      _errorMessage = 'Error al actualizar contador: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Eliminar un álbum
  Future<void> deleteAlbum(String albumId) async {
    try {
      await _deleteAlbumUseCase.call(albumId);
      _albums.removeWhere((album) => album.id == albumId);
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al eliminar álbum: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Escuchar cambios en los álbumes en tiempo real
  Stream<List<Album>> watchAlbums() {
    return _watchAlbumsUseCase.call();
  }

  /// Obtener un álbum por ID
  Album? getAlbumById(String id) {
    try {
      return _albums.firstWhere((album) => album.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Limpiar errores
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Reinicializar estado
  void reset() {
    _state = AlbumsState.initial;
    _albums = [];
    _errorMessage = null;
    notifyListeners();
  }
}