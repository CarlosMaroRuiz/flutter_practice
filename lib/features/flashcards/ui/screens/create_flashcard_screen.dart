import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/common/widgets/custom_app_bar.dart';
import 'package:studyflow/features/albums/ui/providers/albums_provider.dart';
import 'package:studyflow/features/flashcards/ui/providers/flashcards_provider.dart';

class CreateFlashcardScreen extends StatefulWidget {
  final String albumId;

  const CreateFlashcardScreen({
    Key? key,
    required this.albumId,
  }) : super(key: key);

  @override
  State<CreateFlashcardScreen> createState() => _CreateFlashcardScreenState();
}

class _CreateFlashcardScreenState extends State<CreateFlashcardScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _questionController;
  late TextEditingController _answerController;
  int _difficulty = 1;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _questionController = TextEditingController();
    _answerController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _questionController.dispose();
    _answerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Crear Flashcard',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: context.responsivePadding,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Título
                _buildFormLabel(context, 'Título'),
                _buildTextField(
                  controller: _titleController,
                  hint: 'Ej: Teorema de Pitágoras',
                  icon: Icons.text_fields,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa un título';
                    }
                    return null;
                  },
                ),
                SizedBox(height: context.responsiveFontSize(20, 24, 28)),

                // Pregunta
                _buildFormLabel(context, 'Pregunta'),
                _buildTextField(
                  controller: _questionController,
                  hint: 'Escribe la pregunta...',
                  icon: Icons.help_outline,
                  maxLines: 4,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa una pregunta';
                    }
                    return null;
                  },
                ),
                SizedBox(height: context.responsiveFontSize(20, 24, 28)),

                // Respuesta
                _buildFormLabel(context, 'Respuesta'),
                _buildTextField(
                  controller: _answerController,
                  hint: 'Escribe la respuesta...',
                  icon: Icons.check_circle_outline,
                  maxLines: 4,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa una respuesta';
                    }
                    return null;
                  },
                ),
                SizedBox(height: context.responsiveFontSize(20, 24, 28)),

                // Dificultad
                _buildFormLabel(context, 'Nivel de Dificultad'),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.responsiveFontSize(12, 16, 20),
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButton<int>(
                    value: _difficulty,
                    isExpanded: true,
                    underline: const SizedBox(),
                    items: [
                      DropdownMenuItem(
                        value: 1,
                        child: Row(
                          children: [
                            const Icon(Icons.sentiment_satisfied, color: Colors.green),
                            SizedBox(width: context.responsiveFontSize(8, 12, 16)),
                            const Text('Fácil'),
                          ],
                        ),
                      ),
                      DropdownMenuItem(
                        value: 2,
                        child: Row(
                          children: [
                            const Icon(Icons.sentiment_neutral, color: Colors.orange),
                            SizedBox(width: context.responsiveFontSize(8, 12, 16)),
                            const Text('Medio'),
                          ],
                        ),
                      ),
                      DropdownMenuItem(
                        value: 3,
                        child: Row(
                          children: [
                            const Icon(Icons.sentiment_dissatisfied, color: Colors.red),
                            SizedBox(width: context.responsiveFontSize(8, 12, 16)),
                            const Text('Difícil'),
                          ],
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() => _difficulty = value ?? 1);
                    },
                  ),
                ),
                SizedBox(height: context.responsiveFontSize(32, 40, 48)),

                // Botones
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: context.responsiveFontSize(12, 16, 20),
                          ),
                          child: const Text('Cancelar'),
                        ),
                      ),
                    ),
                    SizedBox(width: context.responsiveFontSize(12, 16, 20)),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _createFlashcard,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: context.responsiveFontSize(12, 16, 20),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text('Crear'),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormLabel(BuildContext context, String label) {
    return Text(
      label,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontSize: context.responsiveFontSize(16, 18, 20),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
      ),
      validator: validator,
    );
  }

  void _createFlashcard() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      try {
        final flashcardsProvider = context.read<FlashcardsProvider>();
        final albumsProvider = context.read<AlbumsProvider>();

        // Crear flashcard
        await flashcardsProvider.createFlashcard(
          albumId: widget.albumId,
          title: _titleController.text,
          question: _questionController.text,
          answer: _answerController.text,
          difficulty: _difficulty,
        );

        // ✅ Actualizar contador del álbum
        await albumsProvider.updateAlbumFlashcardCount(
          widget.albumId,
          flashcardsProvider.totalFlashcards,
        );

        if (mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Flashcard "${_titleController.text}" creada exitosamente',
              ),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error al crear flashcard: $e'),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }
}