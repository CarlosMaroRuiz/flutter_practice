import 'package:studyflow/features/pomodoro/domain/entities/pomodoro_session.dart';
import 'package:studyflow/features/pomodoro/domain/repositories/pomodoro_repository.dart';

class ResetPomodoroUseCase {
  final PomodoroRepository repository;

  ResetPomodoroUseCase({required this.repository});

  Future<void> call(PomodoroSession session) async {
    final resetSession = session.copyWith(
      remainingSeconds: session.durationInSeconds,
      status: PomodoroSessionStatus.initial,
    );
    await repository.resetSession(resetSession);
  }
}