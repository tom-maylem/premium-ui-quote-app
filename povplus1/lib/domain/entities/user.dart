class User {
  final String id;
  final String name;
  final String email;
  final bool isPremium;
  final bool notificationsEnabled;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.isPremium = false,
    this.notificationsEnabled = true,
    required this.createdAt,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    bool? isPremium,
    bool? notificationsEnabled,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      isPremium: isPremium ?? this.isPremium,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
