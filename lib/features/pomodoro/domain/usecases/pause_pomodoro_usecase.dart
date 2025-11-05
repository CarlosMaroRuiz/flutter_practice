import 'package:studyflow/features/pomodoro/domain/entities/pomodoro_session.dart';
import 'package:studyflow/features/pomodoro/domain/repositories/pomodoro_repository.dart';

class PausePomodoroUseCase {
  final PomodoroRepository repository;

  PausePomodoroUseCase({required this.repository});

  Future<void> call(PomodoroSession session) async {
    final pausedSession = session.copyWith(
      status: PomodoroSessionStatus.paused,
    );
    await repository.pauseSession(pausedSession);
  }
}