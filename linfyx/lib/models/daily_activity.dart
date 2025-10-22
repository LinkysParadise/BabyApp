enum ActivityType { productive, unproductive }

class DailyActivity {
  final String userId;
  final String description;
  final ActivityType type;
  final DateTime date;

  DailyActivity({
    required this.userId,
    required this.description,
    required this.type,
    required this.date,
  });
}
