import 'package:hive_flutter/hive_flutter.dart';
import 'package:studyflow/features/albums/data/adapters/album_adapter.dart';
import 'package:studyflow/features/flashcards/data/adapters/flashcard_adapter.dart';

class HiveConfig {
  static Future<void> init() async {
    // Inicializar Hive para Flutter
    await Hive.initFlutter();

    Hive.registerAdapter(AlbumModelAdapter());
    Hive.registerAdapter(FlashcardModelAdapter());

    await Hive.openBox<AlbumModel>('albums');
    await Hive.openBox<FlashcardModel>('flashcards');
  }

  static Future<void> close() async {
    await Hive.close();
  }
}