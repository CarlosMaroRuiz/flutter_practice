class AppRoutes {
  // Albums Routes
  static const String albums = 'albums';
  static const String createAlbum = 'createAlbum';
  
  // Flashcards Routes
  static const String flashcards = 'flashcards';
  static const String createFlashcard = 'createFlashcard';
  static const String studyFlashcards = 'studyFlashcards';
  
  // Pomodoro Routes
  static const String pomodoro = 'pomodoro';

  // Paths
  static const String albumsPath = '/albums';
  static const String createAlbumPath = '/albums/create';
  
  static const String flashcardsPath = '/albums/:albumId/flashcards';
  static const String createFlashcardPath = '/albums/:albumId/flashcards/create';
  static const String studyFlashcardsPath = '/albums/:albumId/flashcards/study';
  
  // ✅ Ruta directa de study (para el botón Play)
  static String getStudyPath(String albumId) => '/albums/$albumId/study';
  
  static const String pomodoroPath = '/pomodoro';
}