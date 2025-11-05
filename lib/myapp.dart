import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studyflow/core/router/app_router.dart';
import 'package:studyflow/features/albums/data/adapters/album_adapter.dart';
import 'package:studyflow/features/albums/data/datasources/albums_local_datasource.dart';
import 'package:studyflow/features/albums/data/repositories/albums_repository_impl.dart';
import 'package:studyflow/features/albums/ui/providers/albums_provider.dart';
import 'package:studyflow/features/flashcards/data/adapters/flashcard_adapter.dart';
import 'package:studyflow/features/flashcards/data/datasources/flashcards_local_datasource.dart';
import 'package:studyflow/features/flashcards/data/repositories/flashcards_repository_impl.dart';
import 'package:studyflow/features/flashcards/ui/providers/flashcards_provider.dart';
import 'package:studyflow/features/pomodoro/ui/providers/pomodoro_provider.dart';
import 'package:studyflow/theme/app_theme.dart';
import 'package:hive_flutter/hive_flutter.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter();

    return MultiProvider(
      providers: [
        // ============ ALBUMS PROVIDER ============
        ChangeNotifierProvider(
          create: (_) {
            final albumsBox = Hive.box<AlbumModel>('albums');
            final localDataSource = AlbumsLocalDataSourceImpl(box: albumsBox);
            final repository = AlbumsRepositoryImpl(
              localDataSource: localDataSource,
            );
            return AlbumsProvider(repository: repository);
          },
        ),

        // ============ FLASHCARDS PROVIDER ============
        ChangeNotifierProvider(
          create: (_) {
            final flashcardsBox = Hive.box<FlashcardModel>('flashcards');
            final localDataSource = FlashcardsLocalDataSourceImpl(
              box: flashcardsBox,
            );
            final repository = FlashcardsRepositoryImpl(
              localDataSource: localDataSource,
            );
            return FlashcardsProvider(repository: repository);
          },
        ),

   
        ChangeNotifierProvider(
          create: (_) => PomodoroProvider(),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'StudyFlow',
        routerConfig: appRouter.router,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
      ),
    );
  }
}