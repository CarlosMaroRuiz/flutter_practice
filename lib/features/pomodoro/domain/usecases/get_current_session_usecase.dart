import 'package:studyflow/features/pomodoro/domain/entities/pomodoro_session.dart';
import 'package:studyflow/features/pomodoro/domain/repositories/pomodoro_repository.dart';

class GetCurrentSessionUseCase {
  final PomodoroRepository repository;

  GetCurrentSessionUseCase({required this.repository});

  Future<PomodoroSession> call() async {
    return await repository.getCurrentSession();
  }
}