class Quote {
  final String id;
  final String text;
  final String author;
  final String category;
  final String? country;
  final bool isLiked;
  final int likesCount;
  final bool isSaved;
  final DateTime createdAt;
  const Quote({
    required this.id,
    required this.text,
    required this.author,
    required this.category,
    this.country,
    this.isLiked = false,
    this.likesCount = 0,
    this.isSaved = false,
    required this.createdAt,
  });

  Quote copyWith({
    String? id,
    String? text,
    String? author,
    String? category,
    String? country,
    bool? isLiked,
    int? likesCount,
    bool? isSaved,
    DateTime? createdAt,
  }) {
    return Quote(
      id: id ?? this.id,
      text: text ?? this.text,
      author: author ?? this.author,
      category: category ?? this.category,
      country: country ?? this.country,
      isLiked: isLiked ?? this.isLiked,
      likesCount: likesCount ?? this.likesCount,
      isSaved: isSaved ?? this.isSaved,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Quote &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
