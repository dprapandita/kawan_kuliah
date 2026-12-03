class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.nickname,
    required this.semester,
    required this.university,
    required this.faculty,
    required this.major,
    required this.hasPhoto,
    required this.points,
  });

  final String name;
  final String email;
  final String nickname;
  final int semester;
  final String university;
  final String faculty;
  final String major;
  final bool hasPhoto;
  final int points;

  UserProfile copyWith({
    String? name,
    String? email,
    String? nickname,
    int? semester,
    String? university,
    String? faculty,
    String? major,
    bool? hasPhoto,
    int? points,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      nickname: nickname ?? this.nickname,
      semester: semester ?? this.semester,
      university: university ?? this.university,
      faculty: faculty ?? this.faculty,
      major: major ?? this.major,
      hasPhoto: hasPhoto ?? this.hasPhoto,
      points: points ?? this.points,
    );
  }

  String get initials => initialsOf(name);
}

String initialsOf(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return (parts.first.substring(0, 1) + parts[1].substring(0, 1)).toUpperCase();
}

