import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';

class SessionInfo extends StatelessWidget {
  final int completedSessions;
  final bool isFocusSession;
  final int remainingSeconds;

  const SessionInfo({
    Key? key,
    required this.completedSessions,
    required this.isFocusSession,
    required this.remainingSeconds,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isTimeUp = remainingSeconds <= 0;

    return Container(
      padding: EdgeInsets.all(context.responsiveFontSize(16, 20, 24)),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).primaryColor.withOpacity(0.3),
        ),
      ),
      child: Column(
        children: [
          // Estadísticas principales
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem(
                context,
                'Sesiones Completadas',
                '$completedSessions',
                Icons.check_circle,
              ),
              _buildStatItem(
                context,
                'Tipo de Sesión',
                isFocusSession ? 'Enfoque' : 'Descanso',
                isFocusSession ? Icons.psychology : Icons.coffee, 
              ),
            ],
          ),

          if (isTimeUp) ...[
            SizedBox(height: context.responsiveFontSize(12, 16, 20)),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.responsiveFontSize(12, 16, 20),
                vertical: context.responsiveFontSize(8, 12, 16),
              ),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.amber),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.amber,
                    size: context.responsiveFontSize(18, 20, 24),
                  ),
                  SizedBox(width: context.responsiveFontSize(8, 12, 16)),
                  Expanded(
                    child: Text(
                      '¡Tiempo completado! Presiona Siguiente para continuar.',
                      style: TextStyle(
                        fontSize: context.responsiveFontSize(12, 14, 16),
                        color: Colors.amber,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Column(
      children: [
        Icon(
          icon,
          size: context.responsiveFontSize(24, 28, 32),
          color: Theme.of(context).primaryColor,
        ),
        SizedBox(height: context.responsiveFontSize(8, 12, 16)),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: context.responsiveFontSize(14, 16, 18),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: context.responsiveFontSize(4, 6, 8)),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: context.responsiveFontSize(10, 12, 14),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}