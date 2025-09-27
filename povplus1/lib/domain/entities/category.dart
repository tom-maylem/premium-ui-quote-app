class Category {
  final String id;
  final String name;
  final String description;
  final int quotesCount;

  const Category({
    required this.id,
    required this.name,
    required this.description,
    this.quotesCount = 0,
  });

  Category copyWith({
    String? id,
    String? name,
    String? description,
    int? quotesCount,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      quotesCount: quotesCount ?? this.quotesCount,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Category && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
