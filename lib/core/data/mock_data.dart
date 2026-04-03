import '../models/activity_model.dart';
import '../models/challenge_model.dart';
import '../models/user_model.dart';

class MockData {
  MockData._();

  static final UserModel currentUser = UserModel(
    id: '1',
    name: 'Amirkhan Shonov',
    email: 'Shonov@email.com',
    ecoPoints: 2840,
    rank: 7,
    level: 12,
    carbonSaved: 47.3,
    activitiesCount: 89,
    challengesCompleted: 14,
    streakDays: 11,
    badges: ['pioneer', 'cyclist', 'veggie', 'saver', 'sharer'],
  );

  static final List<ActivityModel> activities = [
    ActivityModel(
      id: '1',
      title: 'Bike to work',
      category: ActivityCategory.transport,
      ecoPoints: 50,
      carbonSaved: 2.3,
      date: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    ActivityModel(
      id: '2',
      title: 'Plant-based lunch',
      category: ActivityCategory.food,
      ecoPoints: 30,
      carbonSaved: 1.5,
      date: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    ActivityModel(
      id: '3',
      title: 'Reusable bag shopping',
      category: ActivityCategory.shopping,
      ecoPoints: 20,
      carbonSaved: 0.3,
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ActivityModel(
      id: '4',
      title: 'LED lights installed',
      category: ActivityCategory.energy,
      ecoPoints: 40,
      carbonSaved: 0.8,
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    ActivityModel(
      id: '5',
      title: 'Short shower (< 5 min)',
      category: ActivityCategory.water,
      ecoPoints: 25,
      carbonSaved: 0.1,
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    ActivityModel(
      id: '6',
      title: 'Composted food waste',
      category: ActivityCategory.waste,
      ecoPoints: 35,
      carbonSaved: 0.6,
      date: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  static final List<ChallengeModel> challenges = [
    ChallengeModel(
      id: '1',
      title: '7-Day Bike Commuter',
      description: 'Bike to work every day for a week',
      emoji: '🚲',
      rewardPoints: 200,
      targetValue: 7,
      currentValue: 4,
      status: ChallengeStatus.active,
      difficulty: ChallengeDifficulty.medium,
      deadline: DateTime.now().add(const Duration(days: 3)),
    ),
    ChallengeModel(
      id: '2',
      title: 'Zero Plastic Week',
      description: 'Avoid single-use plastics for 7 days',
      emoji: '♻️',
      rewardPoints: 300,
      targetValue: 7,
      currentValue: 7,
      status: ChallengeStatus.completed,
      difficulty: ChallengeDifficulty.hard,
    ),
    ChallengeModel(
      id: '3',
      title: 'Veggie Explorer',
      description: 'Eat plant-based meals 5 days in a row',
      emoji: '🥗',
      rewardPoints: 150,
      targetValue: 5,
      currentValue: 2,
      status: ChallengeStatus.active,
      difficulty: ChallengeDifficulty.easy,
      deadline: DateTime.now().add(const Duration(days: 3)),
    ),
    ChallengeModel(
      id: '4',
      title: 'Energy Saver',
      description: 'Reduce energy usage by 20% this month',
      emoji: '⚡',
      rewardPoints: 250,
      targetValue: 100,
      currentValue: 0,
      status: ChallengeStatus.locked,
      difficulty: ChallengeDifficulty.hard,
    ),
    ChallengeModel(
      id: '5',
      title: 'Tree Planter',
      description: 'Plant or sponsor 3 trees',
      emoji: '🌳',
      rewardPoints: 400,
      targetValue: 3,
      currentValue: 1,
      status: ChallengeStatus.active,
      difficulty: ChallengeDifficulty.medium,
      deadline: DateTime.now().add(const Duration(days: 14)),
    ),
    ChallengeModel(
      id: '6',
      title: 'Water Warrior',
      description: 'Reduce daily water usage for 10 days',
      emoji: '💧',
      rewardPoints: 180,
      targetValue: 10,
      currentValue: 0,
      status: ChallengeStatus.locked,
      difficulty: ChallengeDifficulty.medium,
    ),
  ];

  static final List<LeaderboardEntry> leaderboard = [
    const LeaderboardEntry(
      rank: 1,
      name: 'Alikhan Rakhmet',
      points: 5240,
      level: 18,
      emoji: '🌿',
    ),
    const LeaderboardEntry(
      rank: 2,
      name: 'Takhir Yevloyev',
      points: 4890,
      level: 16,
      emoji: '🌱',
    ),
    const LeaderboardEntry(
      rank: 3,
      name: 'Mukhammed Lazgiev',
      points: 4320,
      level: 15,
      emoji: '🍀',
    ),
    const LeaderboardEntry(
      rank: 4,
      name: 'Artyom Danilov',
      points: 3760,
      level: 13,
      emoji: '🌾',
    ),
    const LeaderboardEntry(
      rank: 5,
      name: 'Assanali Yermukhambet',
      points: 3400,
      level: 12,
      emoji: '🍃',
    ),
    const LeaderboardEntry(
      rank: 6,
      name: 'Sanzhar Valliula',
      points: 3100,
      level: 12,
      emoji: '💧',
    ),
    const LeaderboardEntry(
      rank: 7,
      name: 'Amirkhan Shonov',
      points: 2840,
      level: 12,
      emoji: '🌳',
      isCurrentUser: true,
    ),
    const LeaderboardEntry(
      rank: 8,
      name: 'Lionel Messi',
      points: 2600,
      level: 11,
      emoji: '🪨',
    ),
    const LeaderboardEntry(
      rank: 9,
      name: 'Cristiano Ronaldo',
      points: 2300,
      level: 10,
      emoji: '🌲',
    ),
    const LeaderboardEntry(
      rank: 10,
      name: 'Lamin Yamal',
      points: 2100,
      level: 10,
      emoji: '🌍',
    ),
  ];

  // Weekly carbon data (kg CO2 saved per day)
  static const List<double> weeklyCarbonData = [
    1.2,
    3.5,
    2.1,
    4.8,
    2.3,
    5.1,
    3.7,
  ];

  // Monthly carbon data (kg CO2 saved per week)
  static const List<double> monthlyCarbonData = [
    12.4,
    18.7,
    15.2,
    22.6,
    19.8,
    24.1,
  ];

  // Category breakdown (percentage)
  static const Map<ActivityCategory, double> categoryBreakdown = {
    ActivityCategory.transport: 0.35,
    ActivityCategory.food: 0.25,
    ActivityCategory.energy: 0.18,
    ActivityCategory.waste: 0.12,
    ActivityCategory.water: 0.06,
    ActivityCategory.shopping: 0.04,
  };
}
