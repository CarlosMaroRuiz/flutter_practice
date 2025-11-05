import 'package:studyflow/features/pomodoro/domain/entities/pomodoro_session.dart';
import 'package:studyflow/features/pomodoro/domain/repositories/pomodoro_repository.dart';

class StartPomodoroUseCase {
  final PomodoroRepository repository;

  StartPomodoroUseCase({required this.repository});

  Future<void> call({
    required bool isFocusSession,
    int focusDuration = 1500, // 25 minutos
    int breakDuration = 300, // 5 minutos
  }) async {
    final duration = isFocusSession ? focusDuration : breakDuration;
    
    final session = PomodoroSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      durationInSeconds: duration,
      remainingSeconds: duration,
      type: isFocusSession ? PomodoroSessionType.focus : PomodoroSessionType.break_,
      status: PomodoroSessionStatus.running,
      startedAt: DateTime.now(),
    );
    
    await repository.startSession(session);
  }
}