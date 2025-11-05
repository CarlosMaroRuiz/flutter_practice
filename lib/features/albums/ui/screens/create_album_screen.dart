import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/common/widgets/custom_app_bar.dart';
import 'package:studyflow/features/albums/ui/providers/albums_provider.dart';
import 'package:studyflow/theme/app_theme.dart';

class CreateAlbumScreen extends StatefulWidget {
  const CreateAlbumScreen({Key? key}) : super(key: key);

  @override
  State<CreateAlbumScreen> createState() => _CreateAlbumScreenState();
}

class _CreateAlbumScreenState extends State<CreateAlbumScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  int _selectedColorIndex = 0;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Crear Álbum',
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
                // Campo de nombre
                Text(
                  'Nombre del Álbum',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: context.responsiveFontSize(16, 18, 20),
                  ),
                ),
                SizedBox(height: context.responsiveFontSize(8, 12, 16)),
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    hintText: 'Ej: Matemáticas, Historia, Inglés',
                    prefixIcon: const Icon(Icons.collections_bookmark),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa un nombre';
                    }
                    if (value.length < 3) {
                      return 'El nombre debe tener al menos 3 caracteres';
                    }
                    return null;
                  },
                ),
                SizedBox(height: context.responsiveFontSize(24, 32, 40)),

                // Selección de color
                Text(
                  'Color del Álbum',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: context.responsiveFontSize(16, 18, 20),
                  ),
                ),
                SizedBox(height: context.responsiveFontSize(12, 16, 20)),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isMobile ? 4 : 6,
                    crossAxisSpacing: context.responsiveFontSize(8, 12, 16),
                    mainAxisSpacing: context.responsiveFontSize(8, 12, 16),
                  ),
                  itemCount: AppTheme.albumColors.length,
                  itemBuilder: (context, index) {
                    final color = AppTheme.albumColors[index];
                    final isSelected = _selectedColorIndex == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() => _selectedColorIndex = index);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: isSelected
                              ? Border.all(
                                  color: Colors.white,
                                  width: 3,
                                )
                              : null,
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: color.withOpacity(0.5),
                                    blurRadius: 8,
                                    spreadRadius: 2,
                                  ),
                                ]
                              : null,
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 24,
                              )
                            : null,
                      ),
                    );
                  },
                ),
                SizedBox(height: context.responsiveFontSize(32, 40, 48)),

                // Botones de acción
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
                        onPressed: _isLoading ? null : _createAlbum,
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
                              : const Text('Crear Álbum'),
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

  void _createAlbum() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      try {
        await context.read<AlbumsProvider>().createAlbum(
          name: _nameController.text,
          colorValue: AppTheme.albumColors[_selectedColorIndex].value,
        );

        if (mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Álbum "${_nameController.text}" creado exitosamente'),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error al crear álbum: $e'),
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