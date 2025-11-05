import 'package:hive/hive.dart';
import 'package:studyflow/features/albums/domain/entities/album.dart';

part 'album_adapter.g.dart';

@HiveType(typeId: 0)
class AlbumModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int colorValue;

  @HiveField(3)
  int flashcardCount;

  @HiveField(4)
  DateTime createdAt;

  @HiveField(5)
  DateTime updatedAt;

  AlbumModel({
    required this.id,
    required this.name,
    required this.colorValue,
    this.flashcardCount = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  // Convertir modelo de datos a entidad del dominio
  Album toEntity() {
    return Album(
      id: id,
      name: name,
      colorValue: colorValue,
      flashcardCount: flashcardCount,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  // Convertir entidad del dominio a modelo de datos
  factory AlbumModel.fromEntity(Album album) {
    return AlbumModel(
      id: album.id,
      name: album.name,
      colorValue: album.colorValue,
      flashcardCount: album.flashcardCount,
      createdAt: album.createdAt,
      updatedAt: album.updatedAt,
    );
  }

  // Copiar con cambios
  AlbumModel copyWith({
    String? id,
    String? name,
    int? colorValue,
    int? flashcardCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AlbumModel(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      flashcardCount: flashcardCount ?? this.flashcardCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}