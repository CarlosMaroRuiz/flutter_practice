import 'package:studyflow/features/pomodoro/domain/entities/pomodoro_session.dart';
import 'package:studyflow/features/pomodoro/domain/repositories/pomodoro_repository.dart';

class WatchCurrentSessionUseCase {
  final PomodoroRepository repository;

  WatchCurrentSessionUseCase({required this.repository});

  Stream<PomodoroSession> call() {
    return repository.watchCurrentSession();
  }
}