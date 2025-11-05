import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/features/pomodoro/domain/entities/pomodoro_session.dart';

class PomodoroTimer extends StatelessWidget {
  final PomodoroSession? session;
  final VoidCallback onTap;

  const PomodoroTimer({
    Key? key,
    required this.session,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (session == null) {
      return const SizedBox.shrink();
    }

    final progress = session!.progress;
    final timeText = session!.timeFormatted;
    final isFocusSession = session!.isFocusSession;

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Fondo circular con progreso
          SizedBox(
            width: context.responsiveWidth(250, 320, 400),
            height: context.responsiveWidth(250, 320, 400),
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: context.responsiveFontSize(8, 12, 16),
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(
                isFocusSession ? Colors.blue : Colors.green,
              ),
            ),
          ),

          // Contenido central
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Tiempo
              Text(
                timeText,
                style: TextStyle(
                  fontSize: context.responsiveFontSize(48, 64, 80),
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                  letterSpacing: 2,
                ),
              ),

              SizedBox(height: context.responsiveFontSize(12, 16, 20)),

              // Etiqueta de sesión
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.responsiveFontSize(12, 16, 20),
                  vertical: context.responsiveFontSize(6, 8, 10),
                ),
                decoration: BoxDecoration(
                  color: isFocusSession ? Colors.blue : Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isFocusSession ? 'Sesión de Enfoque' : 'Descanso',
                  style: TextStyle(
                    fontSize: context.responsiveFontSize(12, 14, 16),
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),

              SizedBox(height: context.responsiveFontSize(12, 16, 20)),

              // Texto de ayuda
              Text(
                'Toca para alternar pregunta/respuesta',
                style: TextStyle(
                  fontSize: context.responsiveFontSize(10, 12, 14),
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),

          // Indicador de progreso en porcentaje
          Positioned(
            bottom: context.responsiveFontSize(16, 20, 24),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.responsiveFontSize(12, 16, 20),
                vertical: context.responsiveFontSize(4, 6, 8),
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${(progress * 100).toStringAsFixed(0)}%',
                style: TextStyle(
                  fontSize: context.responsiveFontSize(12, 14, 16),
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}