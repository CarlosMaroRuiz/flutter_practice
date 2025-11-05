import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/common/widgets/custom_app_bar.dart';
import 'package:studyflow/common/widgets/custom_bottom_nav_bar.dart';
import 'package:studyflow/common/widgets/empty_state_widget.dart';
import 'package:studyflow/common/widgets/loading_widget.dart';
import 'package:studyflow/core/router/routes.dart';
import 'package:studyflow/features/albums/domain/entities/album.dart';
import 'package:studyflow/features/albums/ui/providers/albums_provider.dart';
import 'package:studyflow/features/albums/ui/widgets/album_grid.dart';
import 'package:studyflow/theme/app_theme.dart';

class AlbumsScreen extends StatefulWidget {
  const AlbumsScreen({Key? key}) : super(key: key);

  @override
  State<AlbumsScreen> createState() => _AlbumsScreenState();
}

class _AlbumsScreenState extends State<AlbumsScreen> {
  int _selectedBottomIndex = 0;

  @override
  void initState() {
    super.initState();
    // Cargar álbumes cuando el widget se inicializa
    Future.microtask(
      () => context.read<AlbumsProvider>().loadAlbums(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Mis Álbumes de Estudio',
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              // Ir a perfil o settings
            },
          ),
        ],
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pushNamed(AppRoutes.createAlbum);
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedBottomIndex,
        onTabChanged: (index) {
          setState(() => _selectedBottomIndex = index);
          _handleBottomNavigation(index);
        },
        items: [
          BottomNavItem(
            icon: Icons.collections_bookmark,
            label: 'Tarjetas',
            index: 0,
          ),
          BottomNavItem(
            icon: Icons.timer,
            label: 'Pomodoro',
            index: 1,
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return Consumer<AlbumsProvider>(
      builder: (context, provider, child) {
        // Estado de carga
        if (provider.isLoading) {
          return const LoadingWidget(
            message: 'Cargando álbumes...',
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
                SizedBox(
                  height: context.responsiveFontSize(12, 20, 28),
                ),
                Text(
                  'Error al cargar',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontSize: context.responsiveFontSize(18, 22, 26),
                  ),
                ),
                SizedBox(
                  height: context.responsiveFontSize(8, 12, 16),
                ),
                Text(
                  provider.errorMessage ?? 'Error desconocido',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: context.responsiveFontSize(12, 14, 16),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: context.responsiveFontSize(20, 28, 36),
                ),
                ElevatedButton(
                  onPressed: () {
                    context.read<AlbumsProvider>().loadAlbums();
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
            title: 'Sin álbumes',
            message: 'Crea tu primer álbum para comenzar a estudiar',
            icon: Icons.collections_bookmark_outlined,
            onAction: () {
              context.pushNamed(AppRoutes.createAlbum);
            },
            actionLabel: 'Crear Álbum',
          );
        }

        // Mostrar grid de álbumes
        return AlbumGrid(
          albums: provider.albums,
          onAlbumTap: (album) {
            context.pushNamed(
              AppRoutes.flashcards,
              pathParameters: {'albumId': album.id},
            );
          },
          onDeleteAlbum: (album) {
            _showDeleteConfirmation(context, album);
          },
          onEditAlbum: (album) {
            _showEditDialog(context, album);
          },
        );
      },
    );
  }

  void _showDeleteConfirmation(BuildContext context, Album album) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar álbum'),
        content: Text(
          '¿Estás seguro de que deseas eliminar "${album.name}"?\n\nEsta acción no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              context.read<AlbumsProvider>().deleteAlbum(album.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Álbum "${album.name}" eliminado'),
                  duration: const Duration(seconds: 2),
                ),
              );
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

  void _showEditDialog(BuildContext context, Album album) {
    final nameController = TextEditingController(text: album.name);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Editar álbum'),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(
            labelText: 'Nombre del álbum',
            hintText: 'Ej: Matemáticas',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                context.read<AlbumsProvider>().updateAlbum(
                  album: album,
                  newName: nameController.text,
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Álbum actualizado'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  void _handleBottomNavigation(int index) {
    if (index == 1) {
      // Ir a Pomodoro
      context.pushNamed(AppRoutes.pomodoro);
    }
    // index == 0 ya está en Albums
  }
}