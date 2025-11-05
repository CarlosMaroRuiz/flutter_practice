import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/common/widgets/custom_app_bar.dart';
import 'package:studyflow/common/widgets/empty_state_widget.dart';
import 'package:studyflow/common/widgets/loading_widget.dart';
import 'package:studyflow/core/router/routes.dart';
import 'package:studyflow/features/albums/ui/providers/albums_provider.dart';
import 'package:studyflow/features/flashcards/domain/entities/flashcard.dart';
import 'package:studyflow/features/flashcards/ui/providers/flashcards_provider.dart';
import 'package:studyflow/features/flashcards/ui/widgets/flashcard_list.dart';

class FlashcardsScreen extends StatefulWidget {
  final String albumId;

  const FlashcardsScreen({
    Key? key,
    required this.albumId,
  }) : super(key: key);

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<FlashcardsProvider>().loadFlashcards(widget.albumId),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Obtener nombre del álbum
    final albumName = context.read<AlbumsProvider>().getAlbumById(widget.albumId)?.name ?? 'Flashcards';

    return Scaffold(
      appBar: CustomAppBar(
        title: albumName,
        showBackButton: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.play_arrow),
            tooltip: 'Estudiar',
            onPressed: () {
              context.pushNamed(
                AppRoutes.studyFlashcards,
                pathParameters: {'albumId': widget.albumId},
              );
            },
          ),
        ],
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pushNamed(
            AppRoutes.createFlashcard,
            pathParameters: {'albumId': widget.albumId},
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody() {
    return Consumer<FlashcardsProvider>(
      builder: (context, provider, child) {
        // Estado de carga
        if (provider.isLoading) {
          return const LoadingWidget(
            message: 'Cargando flashcards...',
          );
        }

        // Estado de error
        if (provider.isError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: context.responsiveFontSize(48, 64, 80),
                  color: Theme.of(context).colorScheme.error,
                ),
                SizedBox(height: context.responsiveFontSize(12, 20, 28)),
                Text(
                  'Error al cargar',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontSize: context.responsiveFontSize(18, 22, 26),
                  ),
                ),
                SizedBox(height: context.responsiveFontSize(20, 28, 36)),
                ElevatedButton(
                  onPressed: () {
                    context.read<FlashcardsProvider>().loadFlashcards(widget.albumId);
                  },
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          );
        }

        // Estado vacío
        if (provider.isEmpty) {
          return EmptyStateWidget(
            title: 'Sin flashcards',
            message: 'Crea tu primera flashcard para este álbum',
            icon: Icons.note_add_outlined,
            onAction: () {
              context.pushNamed(
                AppRoutes.createFlashcard,
                pathParameters: {'albumId': widget.albumId},
              );
            },
            actionLabel: 'Crear Flashcard',
          );
        }

        // Mostrar lista
        return Column(
          children: [
            // Estadísticas
            Padding(
              padding: context.responsivePadding,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatCard(
                    context,
                    'Total',
                    '${provider.totalFlashcards}',
                    Icons.collections_bookmark,
                  ),
                  _buildStatCard(
                    context,
                    'Revisadas',
                    provider.flashcards
                        .where((fc) => fc.timesReviewed > 0)
                        .length
                        .toString(),
                    Icons.done_all,
                  ),
                  _buildStatCard(
                    context,
                    'Tasa Acierto',
                    _calculateSuccessRate(provider.flashcards),
                    Icons.trending_up,
                  ),
                ],
              ),
            ),
            Divider(
              indent: context.responsiveFontSize(16, 24, 32),
              endIndent: context.responsiveFontSize(16, 24, 32),
            ),

            // Lista
            Expanded(
              child: FlashcardList(
                flashcards: provider.flashcards,
                onFlashcardTap: (flashcard) {
                  // Vista previa de flashcard
                },
                onDeleteFlashcard: (flashcard) {
                  _showDeleteConfirmation(context, flashcard);
                },
                onEditFlashcard: (flashcard) {
                  _showEditDialog(context, flashcard);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Column(
      children: [
        Icon(
          icon,
          size: context.responsiveFontSize(20, 24, 28),
          color: Theme.of(context).primaryColor,
        ),
        SizedBox(height: context.responsiveFontSize(4, 6, 8)),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontSize: context.responsiveFontSize(14, 16, 18),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: context.responsiveFontSize(2, 4, 6)),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: context.responsiveFontSize(10, 12, 14),
          ),
        ),
      ],
    );
  }

  String _calculateSuccessRate(List<Flashcard> flashcards) {
    if (flashcards.isEmpty) return '0%';

    final totalReviewed = flashcards.fold<int>(0, (sum, fc) => sum + fc.timesReviewed);
    if (totalReviewed == 0) return '-';

    final totalCorrect = flashcards.fold<int>(0, (sum, fc) => sum + fc.timesCorrect);
    final rate = (totalCorrect / totalReviewed * 100).toStringAsFixed(0);
    return '$rate%';
  }

void _showDeleteConfirmation(BuildContext context, Flashcard flashcard) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Eliminar flashcard'),
      content: const Text(
        '¿Estás seguro de que deseas eliminar esta flashcard?\n\nEsta acción no se puede deshacer.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: () async {
            // Obtener los providers
            final flashcardsProvider = context.read<FlashcardsProvider>();
            final albumsProvider = context.read<AlbumsProvider>();

            // Eliminar flashcard
            await flashcardsProvider.deleteFlashcard(
              flashcard.id,
              widget.albumId,
            );

            // actualizar contador del álbum después de eliminar
            await albumsProvider.updateAlbumFlashcardCount(
              widget.albumId,
              flashcardsProvider.totalFlashcards,
            );

            if (mounted) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Flashcard eliminada'),
                  duration: Duration(seconds: 2),
                ),
              );
            }
          },
          child: const Text(
            'Eliminar',
            style: TextStyle(color: Colors.red),
          ),
        ),
      ],
    ),
  );
}

  void _showEditDialog(BuildContext context, Flashcard flashcard) {
    final titleController = TextEditingController(text: flashcard.title);
    final questionController = TextEditingController(text: flashcard.question);
    final answerController = TextEditingController(text: flashcard.answer);
    int difficulty = flashcard.difficulty;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Editar flashcard'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Título',
                  ),
                ),
                SizedBox(height: context.responsiveFontSize(12, 16, 20)),
                TextField(
                  controller: questionController,
                  decoration: const InputDecoration(
                    labelText: 'Pregunta',
                  ),
                  maxLines: 3,
                ),
                SizedBox(height: context.responsiveFontSize(12, 16, 20)),
                TextField(
                  controller: answerController,
                  decoration: const InputDecoration(
                    labelText: 'Respuesta',
                  ),
                  maxLines: 3,
                ),
                SizedBox(height: context.responsiveFontSize(12, 16, 20)),
                DropdownButton<int>(
                  value: difficulty,
                  items: [
                    DropdownMenuItem(value: 1, child: const Text('Fácil')),
                    DropdownMenuItem(value: 2, child: const Text('Medio')),
                    DropdownMenuItem(value: 3, child: const Text('Difícil')),
                  ],
                  onChanged: (value) {
                    setState(() => difficulty = value ?? 1);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                context.read<FlashcardsProvider>().updateFlashcard(
                  flashcard: flashcard,
                  newTitle: titleController.text,
                  newQuestion: questionController.text,
                  newAnswer: answerController.text,
                  newDifficulty: difficulty,
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Flashcard actualizada'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}