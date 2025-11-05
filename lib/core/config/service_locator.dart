import 'package:hive_flutter/hive_flutter.dart';
import 'package:studyflow/features/albums/data/adapters/album_adapter.dart';
import 'package:studyflow/features/albums/data/datasources/albums_local_datasource.dart';
import 'package:studyflow/features/albums/data/repositories/albums_repository_impl.dart';
import 'package:studyflow/features/flashcards/data/adapters/flashcard_adapter.dart';
import 'package:studyflow/features/flashcards/data/datasources/flashcards_local_datasource.dart';
import 'package:studyflow/features/flashcards/data/repositories/flashcards_repository_impl.dart';

class ServiceLocator {
  static void setupDependencies() {
   
    final albumsBox = Hive.box<AlbumModel>('albums');
    final albumsLocalDataSource = AlbumsLocalDataSourceImpl(box: albumsBox);
    final albumsRepository = AlbumsRepositoryImpl(
      localDataSource: albumsLocalDataSource,
    );

   
    final flashcardsBox = Hive.box<FlashcardModel>('flashcards');
    final flashcardsLocalDataSource = FlashcardsLocalDataSourceImpl(box: flashcardsBox);
    final flashcardsRepository = FlashcardsRepositoryImpl(
      localDataSource: flashcardsLocalDataSource,
    );

   
  }
}
