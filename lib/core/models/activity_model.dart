enum ActivityCategory {
  transport,
  food,
  energy,
  waste,
  water,
  shopping,
}

extension ActivityCategoryExtension on ActivityCategory {
  String get label {
    switch (this) {
      case ActivityCategory.transport:
        return 'Transport';
      case ActivityCategory.food:
        return 'Food';
      case ActivityCategory.energy:
        return 'Energy';
      case ActivityCategory.waste:
        return 'Waste';
      case ActivityCategory.water:
        return 'Water';
      case ActivityCategory.shopping:
        return 'Shopping';
    }
  }

  String get emoji {
    switch (this) {
      case ActivityCategory.transport:
        return '🚲';
      case ActivityCategory.food:
        return '🥗';
      case ActivityCategory.energy:
        return '⚡';
      case ActivityCategory.waste:
        return '♻️';
      case ActivityCategory.water:
        return '💧';
      case ActivityCategory.shopping:
        return '🛍️';
    }
  }
}

class ActivityModel {
  final String id;
  final String title;
  final ActivityCategory category;
  final int ecoPoints;
  final double carbonSaved;
  final DateTime date;
  final String? description;

  const ActivityModel({
    required this.id,
    required this.title,
    required this.category,
    required this.ecoPoints,
    required this.carbonSaved,
    required this.date,
    this.description,
  });
}
