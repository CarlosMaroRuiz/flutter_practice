import 'package:studyflow/features/albums/domain/entities/album.dart';
import 'package:studyflow/features/albums/domain/repositories/albums_repository.dart';

class GetAlbumsUseCase {
  final AlbumsRepository repository;

  GetAlbumsUseCase({required this.repository});

  Future<List<Album>> call() async {
    return await repository.getAllAlbums();
  }
}