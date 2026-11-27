class User {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final String? phoneNumber;
  final String? role;
  final bool isPremium;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.phoneNumber,
    this.role = 'user',
    this.isPremium = false,
    this.createdAt,
    this.updatedAt,
  });

  /// Factory constructor to create a User from a Map / JSON
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      email: map['email']?.toString() ?? '',
      avatarUrl: map['avatarUrl'] ?? map['avatar_url'] ?? map['profileImage'],
      phoneNumber: map['phoneNumber'] ?? map['phone_number'] ?? map['phone'],
      role: map['role']?.toString() ?? 'user',
      isPremium: map['isPremium'] ?? map['is_premium'] ?? false,
      createdAt: map['createdAt'] != null
          ? DateTime.tryParse(map['createdAt'].toString())
          : (map['created_at'] != null
              ? DateTime.tryParse(map['created_at'].toString())
              : null),
      updatedAt: map['updatedAt'] != null
          ? DateTime.tryParse(map['updatedAt'].toString())
          : (map['updated_at'] != null
              ? DateTime.tryParse(map['updated_at'].toString())
              : null),
    );
  }

  factory User.fromJson(Map<String, dynamic> json) => User.fromMap(json);

  /// Converts this User instance to a Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatarUrl': avatarUrl,
      'phoneNumber': phoneNumber,
      'role': role,
      'isPremium': isPremium,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  Map<String, dynamic> toJson() => toMap();

  /// Creates a copy of this User with updated fields
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    String? phoneNumber,
    String? role,
    bool? isPremium,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      role: role ?? this.role,
      isPremium: isPremium ?? this.isPremium,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, role: $role, isPremium: $isPremium)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.id == id &&
        other.name == name &&
        other.email == email &&
        other.avatarUrl == avatarUrl &&
        other.phoneNumber == phoneNumber &&
        other.role == role &&
        other.isPremium == isPremium &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      email,
      avatarUrl,
      phoneNumber,
      role,
      isPremium,
      createdAt,
      updatedAt,
    );
  }
}
