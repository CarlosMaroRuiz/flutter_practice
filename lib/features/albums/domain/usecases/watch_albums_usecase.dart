import 'package:studyflow/features/albums/domain/entities/album.dart';
import 'package:studyflow/features/albums/domain/repositories/albums_repository.dart';

class WatchAlbumsUseCase {
  final AlbumsRepository repository;

  WatchAlbumsUseCase({required this.repository});

  Stream<List<Album>> call() {
    return repository.watchAlbums();
  }
}