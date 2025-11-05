class Album {
  final String id;
  final String name;
  final int colorValue;
  final int flashcardCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  Album({
    required this.id,
    required this.name,
    required this.colorValue,
    this.flashcardCount = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  // Copiar con cambios
  Album copyWith({
    String? id,
    String? name,
    int? colorValue,
    int? flashcardCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Album(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      flashcardCount: flashcardCount ?? this.flashcardCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Album &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          colorValue == other.colorValue;

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ colorValue.hashCode;
}