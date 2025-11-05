enum PomodoroSessionType { focus, break_ }

enum PomodoroSessionStatus { initial, running, paused, completed }

class PomodoroSession {
  final String id;
  final int durationInSeconds; // 1500 segundos = 25 minutos (focus) o 300 (break)
  final int remainingSeconds;
  final PomodoroSessionType type; // focus o break
  final PomodoroSessionStatus status;
  final DateTime startedAt;
  final DateTime? completedAt;
  final int completedFocusSessions; // Contador de sesiones completadas

  PomodoroSession({
    required this.id,
    this.durationInSeconds = 1500,
    required this.remainingSeconds,
    required this.type,
    this.status = PomodoroSessionStatus.initial,
    required this.startedAt,
    this.completedAt,
    this.completedFocusSessions = 0,
  });

  // Copiar con cambios
  PomodoroSession copyWith({
    String? id,
    int? durationInSeconds,
    int? remainingSeconds,
    PomodoroSessionType? type,
    PomodoroSessionStatus? status,
    DateTime? startedAt,
    DateTime? completedAt,
    int? completedFocusSessions,
  }) {
    return PomodoroSession(
      id: id ?? this.id,
      durationInSeconds: durationInSeconds ?? this.durationInSeconds,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      type: type ?? this.type,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      completedFocusSessions: completedFocusSessions ?? this.completedFocusSessions,
    );
  }

  // Calcular progreso (0.0 a 1.0)
  double get progress {
    if (durationInSeconds == 0) return 1.0;
    return (durationInSeconds - remainingSeconds) / durationInSeconds;
  }

  // Convertir segundos a formato MM:SS
  String get timeFormatted {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // Verificar si está en sesión de enfoque
  bool get isFocusSession => type == PomodoroSessionType.focus;

  // Verificar si está en descanso
  bool get isBreakSession => type == PomodoroSessionType.break_;

  // Verificar si está en ejecución
  bool get isRunning => status == PomodoroSessionStatus.running;

  // Verificar si está pausado
  bool get isPaused => status == PomodoroSessionStatus.paused;

  // Verificar si está completado
  bool get isCompleted => status == PomodoroSessionStatus.completed;

  // Verificar si tiempo se acabó
  bool get isTimeUp => remainingSeconds <= 0;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PomodoroSession &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'PomodoroSession(id: $id, type: $type, status: $status, timeFormatted: $timeFormatted)';
  }
}