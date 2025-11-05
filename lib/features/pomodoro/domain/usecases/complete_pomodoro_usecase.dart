import 'package:studyflow/features/pomodoro/domain/entities/pomodoro_session.dart';
import 'package:studyflow/features/pomodoro/domain/repositories/pomodoro_repository.dart';

class CompletePomodoroUseCase {
  final PomodoroRepository repository;

  CompletePomodoroUseCase({required this.repository});

  Future<void> call(PomodoroSession session) async {
    final completedSession = session.copyWith(
      status: PomodoroSessionStatus.completed,
      completedAt: DateTime.now(),
      remainingSeconds: 0,
      // Incrementar contador solo si fue sesión de enfoque
      completedFocusSessions: session.isFocusSession
          ? session.completedFocusSessions + 1
          : session.completedFocusSessions,
    );
    await repository.completeSession(completedSession);
  }
}