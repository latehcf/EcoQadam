enum ChallengeStatus { active, completed, locked }

enum ChallengeDifficulty { easy, medium, hard }

extension ChallengeDifficultyExtension on ChallengeDifficulty {
  String get label {
    switch (this) {
      case ChallengeDifficulty.easy:
        return 'Easy';
      case ChallengeDifficulty.medium:
        return 'Medium';
      case ChallengeDifficulty.hard:
        return 'Hard';
    }
  }
}

class ChallengeModel {
  final String id;
  final String title;
  final String description;
  final String emoji;
  final int rewardPoints;
  final int targetValue;
  final int currentValue;
  final ChallengeStatus status;
  final ChallengeDifficulty difficulty;
  final DateTime? deadline;

  const ChallengeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    required this.rewardPoints,
    required this.targetValue,
    required this.currentValue,
    required this.status,
    required this.difficulty,
    this.deadline,
  });

  double get progress =>
      targetValue > 0 ? (currentValue / targetValue).clamp(0.0, 1.0) : 0.0;

  bool get isCompleted => status == ChallengeStatus.completed;
  bool get isLocked => status == ChallengeStatus.locked;
}
