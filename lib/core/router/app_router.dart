import 'package:go_router/go_router.dart';
import 'package:studyflow/core/router/routes.dart';

// Albums Screens
import 'package:studyflow/features/albums/ui/screens/albums_screen.dart';
import 'package:studyflow/features/albums/ui/screens/create_album_screen.dart';

// Flashcards Screens
import 'package:studyflow/features/flashcards/ui/screens/flashcards_screen.dart';
import 'package:studyflow/features/flashcards/ui/screens/create_flashcard_screen.dart';
import 'package:studyflow/features/flashcards/ui/screens/study_flashcards_screen.dart';

// Pomodoro Screens
import 'package:studyflow/features/pomodoro/ui/screens/pomodoro_screen.dart';

class AppRouter {
  late final GoRouter router = GoRouter(
    initialLocation: AppRoutes.albumsPath,
    routes: [

      GoRoute(
        path: AppRoutes.albumsPath,
        name: AppRoutes.albums,
        builder: (context, state) => const AlbumsScreen(),
        routes: [
          // Create Album
          GoRoute(
            path: 'create',
            name: AppRoutes.createAlbum,
            builder: (context, state) => const CreateAlbumScreen(),
          ),

          // ============ FLASHCARDS ROUTES ============
          GoRoute(
            path: ':albumId/flashcards',
            name: AppRoutes.flashcards,
            builder: (context, state) {
              final albumId = state.pathParameters['albumId']!;
              return FlashcardsScreen(albumId: albumId);
            },
            routes: [
         
              GoRoute(
                path: 'create',
                name: AppRoutes.createFlashcard,
                builder: (context, state) {
                  final albumId = state.pathParameters['albumId']!;
                  return CreateFlashcardScreen(albumId: albumId);
                },
              ),

     
              GoRoute(
                path: 'study',
                name: AppRoutes.studyFlashcards,
                builder: (context, state) {
                  final albumId = state.pathParameters['albumId']!;
                  return StudyFlashcardsScreen(albumId: albumId);
                },
              ),
            ],
          ),

          // ============ STUDY ROUTE DIRECTA ============
          // ✅ AGREGAR ESTO - Ruta directa desde albums
          GoRoute(
            path: ':albumId/study',
            name: 'studyDirect',
            builder: (context, state) {
              final albumId = state.pathParameters['albumId']!;
              return StudyFlashcardsScreen(albumId: albumId);
            },
          ),
        ],
      ),

      // ============ POMODORO ROUTE ============
      GoRoute(
        path: AppRoutes.pomodoroPath,
        name: AppRoutes.pomodoro,
        builder: (context, state) => const PomodoroScreen(),
      ),
    ],
  );
}