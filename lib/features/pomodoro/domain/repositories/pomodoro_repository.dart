import 'package:studyflow/features/pomodoro/domain/entities/pomodoro_session.dart';

abstract class PomodoroRepository {
  /// Obtener la sesión actual en memoria
  Future<PomodoroSession> getCurrentSession();

  /// Iniciar una nueva sesión (focus o break)
  Future<void> startSession(PomodoroSession session);

  /// Actualizar la sesión actual
  Future<void> updateSession(PomodoroSession session);

  /// Completar la sesión
  Future<void> completeSession(PomodoroSession session);

  /// Pausar la sesión
  Future<void> pauseSession(PomodoroSession session);

  /// Reiniciar la sesión a sus valores iniciales
  Future<void> resetSession(PomodoroSession session);

  /// Escuchar cambios en la sesión actual
  Stream<PomodoroSession> watchCurrentSession();
}