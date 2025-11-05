import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';

class FlashcardItem extends StatelessWidget {
  final Flashcard flashcard;
  final VoidCallback onTap;
  final VoidCallback? onDeletePressed;
  final VoidCallback? onEditPressed;

  const FlashcardItem({
    Key? key,
    required this.flashcard,
    required this.onTap,
    this.onDeletePressed,
    this.onEditPressed,
  }) : super(key: key);

  String _getDifficultyLabel(int difficulty) {
    switch (difficulty) {
      case 1:
        return 'Fácil';
      case 2:
        return 'Medio';
      case 3:
        return 'Difícil';
      default:
        return 'Desconocido';
    }
  }

  Color _getDifficultyColor(int difficulty) {
    switch (difficulty) {
      case 1:
        return Colors.green;
      case 2:
        return Colors.orange;
      case 3:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        margin: EdgeInsets.symmetric(
          vertical: context.responsiveFontSize(6, 8, 10),
        ),
        child: Padding(
          padding: EdgeInsets.all(context.responsiveFontSize(12, 16, 20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título y acciones
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Título
                        Text(
                          flashcard.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: context.responsiveFontSize(14, 16, 18),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: context.responsiveFontSize(4, 6, 8)),

                        // Pregunta preview
                        Text(
                          flashcard.question,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: context.responsiveFontSize(11, 13, 15),
                            color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: context.responsiveFontSize(8, 12, 16)),

                  // Botón de menú
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'edit' && onEditPressed != null) {
                        onEditPressed!();
                      } else if (value == 'delete' && onDeletePressed != null) {
                        onDeletePressed!();
                      }
                    },
                    itemBuilder: (BuildContext context) => [
                      PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            const Icon(Icons.edit, size: 18),
                            SizedBox(width: context.responsiveFontSize(8, 12, 16)),
                            const Text('Editar'),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            const Icon(Icons.delete, size: 18, color: Colors.red),
                            SizedBox(width: context.responsiveFontSize(8, 12, 16)),
                            const Text(
                              'Eliminar',
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ],
                    icon: Icon(
                      Icons.more_vert,
                      size: context.responsiveFontSize(18, 20, 22),
                    ),
                  ),
                ],
              ),

              SizedBox(height: context.responsiveFontSize(8, 12, 16)),

              // Fila de dificultad y revisiones
              Row(
                children: [
                  // Dificultad
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.responsiveFontSize(8, 10, 12),
                      vertical: context.responsiveFontSize(4, 6, 8),
                    ),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(flashcard.difficulty).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _getDifficultyLabel(flashcard.difficulty),
                      style: TextStyle(
                        fontSize: context.responsiveFontSize(10, 12, 14),
                        color: _getDifficultyColor(flashcard.difficulty),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  SizedBox(width: context.responsiveFontSize(8, 12, 16)),

                  // Revisiones
                  if (flashcard.timesReviewed > 0) ...[
                    Icon(
                      Icons.done_all,
                      size: context.responsiveFontSize(14, 16, 18),
                      color: Colors.green,
                    ),
                    SizedBox(width: context.responsiveFontSize(4, 6, 8)),
                    Text(
                      '${flashcard.timesReviewed} revisadas',
                      style: TextStyle(
                        fontSize: context.responsiveFontSize(10, 12, 14),
                        color: Colors.green,
                      ),
                    ),
                  ] else ...[
                    Icon(
                      Icons.schedule,
                      size: context.responsiveFontSize(14, 16, 18),
                      color: Colors.grey,
                    ),
                    SizedBox(width: context.responsiveFontSize(4, 6, 8)),
                    Text(
                      'No revisada',
                      style: TextStyle(
                        fontSize: context.responsiveFontSize(10, 12, 14),
                        color: Colors.grey,
                      ),
                    ),
                  ],

                  const Spacer(),

                  // Tasa de aciertos
                  if (flashcard.timesReviewed > 0)
                    Text(
                      '${((flashcard.timesCorrect / flashcard.timesReviewed) * 100).toStringAsFixed(0)}% acertos',
                      style: TextStyle(
                        fontSize: context.responsiveFontSize(10, 12, 14),
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}