import 'package:studyflow/features/albums/domain/entities/album.dart';

abstract class AlbumsRepository {
  Future<List<Album>> getAllAlbums();
  Future<Album?> getAlbumById(String id);
  Future<void> createAlbum(Album album);
  Future<void> updateAlbum(Album album);
  Future<void> deleteAlbum(String id);
  Stream<List<Album>> watchAlbums();
}