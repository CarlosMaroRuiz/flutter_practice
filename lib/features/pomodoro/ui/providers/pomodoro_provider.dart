import 'dart:async';
import 'package:flutter/material.dart';
import 'package:studyflow/features/pomodoro/domain/entities/pomodoro_session.dart';
import 'package:studyflow/features/pomodoro/domain/repositories/pomodoro_repository.dart';
import 'package:studyflow/features/pomodoro/domain/usecases/complete_pomodoro_usecase.dart';
import 'package:studyflow/features/pomodoro/domain/usecases/pause_pomodoro_usecase.dart';
import 'package:studyflow/features/pomodoro/domain/usecases/reset_pomodoro_usecase.dart';
import 'package:studyflow/features/pomodoro/domain/usecases/start_pomodoro_usecase.dart';


class _PomodoroInMemoryRepository implements PomodoroRepository {
  PomodoroSession? _currentSession;

  @override
  Future<PomodoroSession> getCurrentSession() async {
    if (_currentSession == null) {
      _currentSession = PomodoroSession(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        durationInSeconds: 1500,
        remainingSeconds: 1500,
        type: PomodoroSessionType.focus,
        status: PomodoroSessionStatus.initial,
        startedAt: DateTime.now(),
      );
    }
    return _currentSession!;
  }

  @override
  Future<void> startSession(PomodoroSession session) async {
    _currentSession = session;
  }

  @override
  Future<void> updateSession(PomodoroSession session) async {
    _currentSession = session;
  }

  @override
  Future<void> completeSession(PomodoroSession session) async {
    _currentSession = session;
  }

  @override
  Future<void> pauseSession(PomodoroSession session) async {
    _currentSession = session;
  }

  @override
  Future<void> resetSession(PomodoroSession session) async {
    _currentSession = session;
  }

  @override
  Stream<PomodoroSession> watchCurrentSession() {
    return Stream.periodic(Duration(seconds: 1), (_) {
      return _currentSession ??
          PomodoroSession(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            durationInSeconds: 1500,
            remainingSeconds: 1500,
            type: PomodoroSessionType.focus,
            status: PomodoroSessionStatus.initial,
            startedAt: DateTime.now(),
          );
    });
  }
}

class PomodoroProvider extends ChangeNotifier {
  // Repository en memoria
  late final PomodoroRepository _repository = _PomodoroInMemoryRepository();

  // Use Cases
  late final StartPomodoroUseCase _startPomodoroUseCase;
  late final PausePomodoroUseCase _pausePomodoroUseCase;
  late final ResetPomodoroUseCase _resetPomodoroUseCase;
  late final CompletePomodoroUseCase _completePomodoroUseCase;

  // Estado
  PomodoroSession? _currentSession;
  Timer? _timer;
  bool _isRunning = false;
  int _completedFocusSessions = 0;

  PomodoroProvider() {
    _initializeUseCases();
    _initializeSession();
  }


  PomodoroSession? get currentSession => _currentSession;
  bool get isRunning => _isRunning;
  bool get isPaused => _currentSession?.isPaused ?? false;
  bool get isFocusSession => _currentSession?.isFocusSession ?? true;
  bool get isTimeUp => _currentSession?.isTimeUp ?? false;
  int get completedFocusSessions => _completedFocusSessions;
  
  String get timeFormatted => _currentSession?.timeFormatted ?? '25:00';
  double get progress => _currentSession?.progress ?? 0.0;
  
  bool get canStart => !isRunning && _currentSession != null;
  bool get canPause => isRunning && _currentSession != null;
  bool get canReset => _currentSession != null;

  // ============ INICIALIZACIÓN ============
  void _initializeUseCases() {
    _startPomodoroUseCase = StartPomodoroUseCase(repository: _repository);
    _pausePomodoroUseCase = PausePomodoroUseCase(repository: _repository);
    _resetPomodoroUseCase = ResetPomodoroUseCase(repository: _repository);
    _completePomodoroUseCase = CompletePomodoroUseCase(repository: _repository);
  }

  Future<void> _initializeSession() async {
    _currentSession = await _repository.getCurrentSession();
    notifyListeners();
  }

  // ============ MÉTODOS PÚBLICOS ============

  /// Iniciar Pomodoro
  Future<void> startPomodoro({
    bool isFocusSession = true,
    int focusDuration = 1500, // 25 minutos
    int breakDuration = 300, // 5 minutos
  }) async {
    try {
      await _startPomodoroUseCase.call(
        isFocusSession: isFocusSession,
        focusDuration: focusDuration,
        breakDuration: breakDuration,
      );

      _currentSession = await _repository.getCurrentSession();
      _isRunning = true;
      _startTimer();
      notifyListeners();
    } catch (e) {
      debugPrint('Error al iniciar Pomodoro: $e');
    }
  }

  /// Pausar Pomodoro
  Future<void> pausePomodoro() async {
    try {
      if (_currentSession == null) return;

      _stopTimer();
      await _pausePomodoroUseCase.call(_currentSession!);

      _isRunning = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error al pausar Pomodoro: $e');
    }
  }

  /// Reanudar Pomodoro
  Future<void> resumePomodoro() async {
    try {
      if (_currentSession == null) return;

      final resumedSession = _currentSession!.copyWith(
        status: PomodoroSessionStatus.running,
      );
      await _repository.updateSession(resumedSession);

      _isRunning = true;
      _startTimer();
      notifyListeners();
    } catch (e) {
      debugPrint('Error al reanudar Pomodoro: $e');
    }
  }

  /// Reiniciar Pomodoro
  Future<void> resetPomodoro() async {
    try {
      if (_currentSession == null) return;

      _stopTimer();
      await _resetPomodoroUseCase.call(_currentSession!);

      _currentSession = await _repository.getCurrentSession();
      _isRunning = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error al reiniciar Pomodoro: $e');
    }
  }

  /// Completar Pomodoro
  Future<void> completePomodoro() async {
    try {
      if (_currentSession == null) return;

      _stopTimer();
      await _completePomodoroUseCase.call(_currentSession!);

      if (_currentSession!.isFocusSession) {
        _completedFocusSessions++;
      }

      // Crear nueva sesión por defecto
      await _initializeSession();
      _isRunning = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error al completar Pomodoro: $e');
    }
  }

  // ============ TIMER PRIVADO ============
  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (_) async {
      if (_currentSession == null) return;

      int newRemainingSeconds = _currentSession!.remainingSeconds - 1;

      if (newRemainingSeconds <= 0) {
        // Tiempo se acabó
        await completePomodoro();
        return;
      }

      final updatedSession = _currentSession!.copyWith(
        remainingSeconds: newRemainingSeconds,
      );

      await _repository.updateSession(updatedSession);
      _currentSession = updatedSession;
      notifyListeners();
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  // ============ LIFECYCLE ============
  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }
}