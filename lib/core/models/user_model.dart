class UserModel {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final int ecoPoints;
  final int rank;
  final int level;
  final double carbonSaved;
  final int activitiesCount;
  final int challengesCompleted;
  final int streakDays;
  final List<String> badges;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.ecoPoints,
    required this.rank,
    required this.level,
    required this.carbonSaved,
    required this.activitiesCount,
    required this.challengesCompleted,
    required this.streakDays,
    required this.badges,
  });
}

class LeaderboardEntry {
  final int rank;
  final String name;
  final int points;
  final int level;
  final String emoji;
  final bool isCurrentUser;

  const LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.points,
    required this.level,
    required this.emoji,
    this.isCurrentUser = false,
  });
}
