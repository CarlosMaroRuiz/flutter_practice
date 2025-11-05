import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';

class StudyProgress extends StatelessWidget {
  final int current;
  final int total;
  final double progress;

  const StudyProgress({
    Key? key,
    required this.current,
    required this.total,
    required this.progress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Contador
        Text(
          '$current de $total',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontSize: context.responsiveFontSize(18, 22, 26),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: context.responsiveFontSize(12, 16, 20)),

        // Barra de progreso
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: context.responsiveFontSize(8, 10, 12),
            backgroundColor: Theme.of(context).colorScheme.outline.withOpacity(0.3),
            valueColor: AlwaysStoppedAnimation<Color>(
              Theme.of(context).primaryColor,
            ),
          ),
        ),
        SizedBox(height: context.responsiveFontSize(8, 12, 16)),

        // Porcentaje
        Text(
          '${(progress * 100).toStringAsFixed(0)}%',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: context.responsiveFontSize(12, 14, 16),
            color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}