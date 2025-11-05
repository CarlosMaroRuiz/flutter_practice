import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/common/widgets/custom_app_bar.dart';
import 'package:studyflow/common/widgets/loading_widget.dart';
import 'package:studyflow/features/albums/ui/providers/albums_provider.dart';
import 'package:studyflow/features/flashcards/ui/providers/flashcards_provider.dart';
import 'package:studyflow/features/flashcards/ui/widgets/flashcard_flip.dart';
import 'package:studyflow/features/flashcards/ui/widgets/study_progress.dart';

class StudyFlashcardsScreen extends StatefulWidget {
  final String albumId;

  const StudyFlashcardsScreen({
    Key? key,
    required this.albumId,
  }) : super(key: key);

  @override
  State<StudyFlashcardsScreen> createState() => _StudyFlashcardsScreenState();
}

class _StudyFlashcardsScreenState extends State<StudyFlashcardsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<FlashcardsProvider>().loadFlashcards(widget.albumId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final albumName = context
            .read<AlbumsProvider>()
            .getAlbumById(widget.albumId)
            ?.name ??
        'Estudio';

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Estudiar: $albumName',
        showBackButton: true,
      ),
      body: Consumer<FlashcardsProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const LoadingWidget(message: 'Cargando...');
          }

          if (provider.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.note_add_outlined,
                    size: context.responsiveFontSize(48, 64, 80),
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  SizedBox(height: context.responsiveFontSize(16, 24, 32)),
                  Text(
                    'Sin flashcards para estudiar',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ],
              ),
            );
          }

          return Stack(
            children: [
              // Fondo degradado
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Theme.of(context).primaryColor.withOpacity(0.1),
                      Theme.of(context).primaryColor.withOpacity(0.05),
                    ],
                  ),
                ),
              ),

              // Contenido con SingleChildScrollView para responsividad
              SingleChildScrollView(
                child: Padding(
                  padding: context.responsivePadding,
                  child: SizedBox(
                    height: context.screenHeight - 200,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Progreso (arriba)
                        StudyProgress(
                          current: provider.currentFlashcardIndex + 1,
                          total: provider.totalFlashcards,
                          progress: provider.progress,
                        ),

                        // Flashcard flip (centro expandible)
                        Expanded(
                          child: Center(
                            child: SingleChildScrollView(
                              child: FlashcardFlip(
                                flashcard: provider.currentFlashcard!,
                                isFlipped: provider.isFlipped,
                                onFlip: () {
                                  provider.toggleFlashcard();
                                },
                              ),
                            ),
                          ),
                        ),

                        // Botones (abajo)
                        Column(
                          children: [
                            // Botones de respuesta
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: provider.isFlipped
                                        ? () {
                                            provider.recordReview(false);
                                            if (!provider.isLastFlashcard) {
                                              provider.nextFlashcard();
                                            } else {
                                              _showFinishDialog(context, provider);
                                            }
                                          }
                                        : null,
                                    icon: const Icon(Icons.close),
                                    label: const Text('No sabía'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                      foregroundColor: Colors.white,
                                      padding: EdgeInsets.symmetric(
                                        vertical:
                                            context.responsiveFontSize(12, 16, 20),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    width:
                                        context.responsiveFontSize(8, 12, 16)),
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: provider.isFlipped
                                        ? () {
                                            provider.recordReview(true);
                                            if (!provider.isLastFlashcard) {
                                              provider.nextFlashcard();
                                            } else {
                                              _showFinishDialog(context, provider);
                                            }
                                          }
                                        : null,
                                    icon: const Icon(Icons.check),
                                    label: const Text('Sabía'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green,
                                      foregroundColor: Colors.white,
                                      padding: EdgeInsets.symmetric(
                                        vertical:
                                            context.responsiveFontSize(12, 16, 20),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                                height: context.responsiveFontSize(12, 16, 20)),

                            // Botones de navegación
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: provider.isFirstFlashcard
                                        ? null
                                        : () {
                                            provider.previousFlashcard();
                                          },
                                    icon: const Icon(Icons.arrow_back),
                                    label: const Text('Anterior'),
                                    style: OutlinedButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                        vertical:
                                            context.responsiveFontSize(12, 16, 20),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    width:
                                        context.responsiveFontSize(8, 12, 16)),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: provider.isLastFlashcard
                                        ? null
                                        : () {
                                            provider.nextFlashcard();
                                          },
                                    icon: const Icon(Icons.arrow_forward),
                                    label: const Text('Siguiente'),
                                    style: OutlinedButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                        vertical:
                                            context.responsiveFontSize(12, 16, 20),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showFinishDialog(BuildContext context, FlashcardsProvider provider) {
    final stats = provider.getStatistics();
    final correctRate = stats['correctRate'] as double;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('¡Sesión completada!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              correctRate >= 70 ? Icons.emoji_events : Icons.sentiment_satisfied,
              size: context.responsiveFontSize(48, 64, 80),
              color: Theme.of(context).primaryColor,
            ),
            SizedBox(height: context.responsiveFontSize(16, 24, 32)),
            Text(
              'Tasa de aciertos: ${correctRate.toStringAsFixed(1)}%',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.responsiveFontSize(8, 12, 16)),
            Text(
              'Muy bien, sigue practicando!',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // Volver a flashcards list
            },
            child: const Text('Terminar'),
          ),
          TextButton(
            onPressed: () {
              provider.reset();
              provider.loadFlashcards(widget.albumId);
              Navigator.pop(context);
            },
            child: const Text('Estudiar de nuevo'),
          ),
        ],
      ),
    );
  }
}