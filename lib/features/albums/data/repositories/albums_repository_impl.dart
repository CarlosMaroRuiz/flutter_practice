import 'package:studyflow/features/albums/data/datasources/albums_local_datasource.dart';
import 'package:studyflow/features/albums/domain/entities/album.dart';
import 'package:studyflow/features/albums/domain/repositories/albums_repository.dart';

class AlbumsRepositoryImpl implements AlbumsRepository {
  final AlbumsLocalDataSource localDataSource;

  AlbumsRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Album>> getAllAlbums() async {
    return await localDataSource.getAllAlbums();
  }

  @override
  Future<Album?> getAlbumById(String id) async {
    return await localDataSource.getAlbumById(id);
  }

  @override
  Future<void> createAlbum(Album album) async {
    return await localDataSource.createAlbum(album);
  }

  @override
  Future<void> updateAlbum(Album album) async {
    return await localDataSource.updateAlbum(album);
  }

  @override
  Future<void> deleteAlbum(String id) async {
    return await localDataSource.deleteAlbum(id);
  }

  @override
  Stream<List<Album>> watchAlbums() {
    return localDataSource.watchAlbums();
  }
}
