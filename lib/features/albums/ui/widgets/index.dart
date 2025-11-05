import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/features/albums/domain/entities/album.dart';

class AlbumCard extends StatelessWidget {
  final Album album;
  final VoidCallback onTap;
  final VoidCallback? onDeletePressed;
  final VoidCallback? onEditPressed;

  const AlbumCard({
    Key? key,
    required this.album,
    required this.onTap,
    this.onDeletePressed,
    this.onEditPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final cardColor = Color(album.colorValue);

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                cardColor,
                cardColor.withOpacity(0.7),
              ],
            ),
          ),
          child: Stack(
            children: [
              // Contenido principal
              Padding(
                padding: EdgeInsets.all(context.responsiveFontSize(12, 16, 20)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Título
                    Text(
                      album.name,
                      style: TextStyle(
                        fontSize: context.responsiveFontSize(16, 18, 20),
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    // Contador de flashcards
                    Row(
                      children: [
                        Icon(
                          Icons.collections_bookmark,
                          size: context.responsiveFontSize(16, 18, 20),
                          color: Colors.white,
                        ),
                        SizedBox(width: context.responsiveFontSize(4, 6, 8)),
                        Text(
                          '${album.flashcardCount} tarjetas',
                          style: TextStyle(
                            fontSize: context.responsiveFontSize(12, 14, 16),
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Botones de acción (esquina superior derecha)
              Positioned(
                top: context.responsiveFontSize(8, 12, 16),
                right: context.responsiveFontSize(8, 12, 16),
                child: PopupMenuButton<String>(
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
                    color: Colors.white,
                    size: context.responsiveFontSize(20, 24, 28),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}