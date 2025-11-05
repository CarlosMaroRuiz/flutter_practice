import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';

class TimerControls extends StatelessWidget {
  final bool isRunning;
  final bool canStart;
  final bool canPause;
  final bool canReset;
  final VoidCallback? onStart;
  final VoidCallback? onPause;
  final VoidCallback? onResume;
  final VoidCallback? onReset;

  const TimerControls({
    Key? key,
    required this.isRunning,
    required this.canStart,
    required this.canPause,
    required this.canReset,
    this.onStart,
    this.onPause,
    this.onResume,
    this.onReset,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Botón principal (Start/Pause/Resume)
        SizedBox(
          width: double.infinity,
          height: context.responsiveFontSize(50, 60, 70),
          child: ElevatedButton.icon(
            onPressed: isRunning ? onPause : (canStart ? onStart : onResume),
            icon: Icon(
              isRunning ? Icons.pause : Icons.play_arrow,
              size: context.responsiveFontSize(24, 28, 32),
            ),
            label: Text(
              isRunning ? 'Pausar' : 'Iniciar',
              style: TextStyle(
                fontSize: context.responsiveFontSize(16, 18, 20),
                fontWeight: FontWeight.w600,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: isRunning ? Colors.orange : Colors.green,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),

        SizedBox(height: context.responsiveFontSize(12, 16, 20)),

        // Botones secundarios
        Row(
          children: [
            // Reiniciar
            Expanded(
              child: OutlinedButton.icon(
                onPressed: canReset ? onReset : null,
                icon: const Icon(Icons.refresh),
                label: const Text('Reiniciar'),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    vertical: context.responsiveFontSize(12, 16, 20),
                  ),
                ),
              ),
            ),
            SizedBox(width: context.responsiveFontSize(8, 12, 16)),

            // Cambiar tipo de sesión (placeholder)
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  // Cambiar entre focus y break
                },
                icon: const Icon(Icons.swap_horiz),
                label: const Text('Cambiar'),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    vertical: context.responsiveFontSize(12, 16, 20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}