import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';
import 'package:studyflow/features/albums/domain/entities/album.dart';
import 'album_card.dart';

class AlbumGrid extends StatelessWidget {
  final List<Album> albums;
  final Function(Album) onAlbumTap;
  final Function(Album) onDeleteAlbum;
  final Function(Album) onEditAlbum;

  const AlbumGrid({
    Key? key,
    required this.albums,
    required this.onAlbumTap,
    required this.onDeleteAlbum,
    required this.onEditAlbum,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final isTablet = context.isTablet;

    // Determinar número de columnas según tamaño de pantalla
    int crossAxisCount;
    if (isMobile) {
      crossAxisCount = 2;
    } else if (isTablet) {
      crossAxisCount = 3;
    } else {
      crossAxisCount = 4;
    }

    return GridView.builder(
      padding: context.responsivePadding,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: 1,
        crossAxisSpacing: context.responsiveFontSize(8, 12, 16),
        mainAxisSpacing: context.responsiveFontSize(8, 12, 16),
      ),
      itemCount: albums.length,
      itemBuilder: (context, index) {
        final album = albums[index];
        return AlbumCard(
          album: album,
          onTap: () => onAlbumTap(album),
          onDeletePressed: () => onDeleteAlbum(album),
          onEditPressed: () => onEditAlbum(album),
        );
      },
    );
  }
}