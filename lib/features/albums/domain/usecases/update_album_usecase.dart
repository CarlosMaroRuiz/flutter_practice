import 'package:studyflow/features/albums/domain/entities/album.dart';
import 'package:studyflow/features/albums/domain/repositories/albums_repository.dart';

class UpdateAlbumUseCase {
  final AlbumsRepository repository;

  UpdateAlbumUseCase({required this.repository});

  Future<void> call(Album album) async {
    return await repository.updateAlbum(album);
  }
}