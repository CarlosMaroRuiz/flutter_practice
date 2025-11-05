import 'package:hive_flutter/hive_flutter.dart';
import 'package:studyflow/features/albums/data/adapters/album_adapter.dart';
import 'package:studyflow/features/albums/domain/entities/album.dart';

abstract class AlbumsLocalDataSource {
  Future<List<Album>> getAllAlbums();
  Future<Album?> getAlbumById(String id);
  Future<void> createAlbum(Album album);
  Future<void> updateAlbum(Album album);
  Future<void> deleteAlbum(String id);
  Stream<List<Album>> watchAlbums();
}

class AlbumsLocalDataSourceImpl implements AlbumsLocalDataSource {
  final Box<AlbumModel> box;

  AlbumsLocalDataSourceImpl({required this.box});

  @override
  Future<List<Album>> getAllAlbums() async {
    try {
      final models = box.values.toList();
      return models.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Error al obtener álbumes: $e');
    }
  }

  @override
  Future<Album?> getAlbumById(String id) async {
    try {
      final model = box.values.firstWhere(
        (album) => album.id == id,
        orElse: () => null as AlbumModel,
      );
      return model?.toEntity();
    } catch (e) {
      throw Exception('Error al obtener álbum: $e');
    }
  }

  @override
  Future<void> createAlbum(Album album) async {
    try {
      final model = AlbumModel.fromEntity(album);
      await box.add(model);
    } catch (e) {
      throw Exception('Error al crear álbum: $e');
    }
  }

  @override
  Future<void> updateAlbum(Album album) async {
    try {
      final index = box.values.toList().indexWhere(
            (item) => item.id == album.id,
          );

      if (index != -1) {
        final model = AlbumModel.fromEntity(album);
        await box.putAt(index, model);
      } else {
        throw Exception('Álbum no encontrado');
      }
    } catch (e) {
      throw Exception('Error al actualizar álbum: $e');
    }
  }

  @override
  Future<void> deleteAlbum(String id) async {
    try {
      final index = box.values.toList().indexWhere(
            (item) => item.id == id,
          );

      if (index != -1) {
        await box.deleteAt(index);
      } else {
        throw Exception('Álbum no encontrado');
      }
    } catch (e) {
      throw Exception('Error al eliminar álbum: $e');
    }
  }

  @override
  Stream<List<Album>> watchAlbums() {
    try {
      return box.watch().map(
        (_) {
          final models = box.values.toList();
          return models.map((model) => model.toEntity()).toList();
        },
      );
    } catch (e) {
      throw Exception('Error al escuchar álbumes: $e');
    }
  }
}