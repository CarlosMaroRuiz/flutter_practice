import 'package:studyflow/features/albums/domain/repositories/albums_repository.dart';

class DeleteAlbumUseCase {
  final AlbumsRepository repository;

  DeleteAlbumUseCase({required this.repository});

  Future<void> call(String id) async {
    return await repository.deleteAlbum(id);
  }
}