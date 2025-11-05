import 'package:studyflow/features/albums/domain/entities/album.dart';
import 'package:studyflow/features/albums/domain/repositories/albums_repository.dart';

class CreateAlbumUseCase {
  final AlbumsRepository repository;

  CreateAlbumUseCase({required this.repository});

  Future<void> call(Album album) async {
    return await repository.createAlbum(album);
  }
}