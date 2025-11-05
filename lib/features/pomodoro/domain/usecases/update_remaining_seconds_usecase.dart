import 'package:studyflow/features/pomodoro/domain/entities/pomodoro_session.dart';
import 'package:studyflow/features/pomodoro/domain/repositories/pomodoro_repository.dart';

class UpdateRemainingSecondsUseCase {
  final PomodoroRepository repository;

  UpdateRemainingSecondsUseCase({required this.repository});

  Future<void> call(PomodoroSession session, int remainingSeconds) async {
    final updatedSession = session.copyWith(
      remainingSeconds: remainingSeconds,
    );
    await repository.updateSession(updatedSession);
  }
}