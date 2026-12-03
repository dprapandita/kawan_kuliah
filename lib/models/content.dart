class FaqItem {
  const FaqItem({required this.question, required this.answer});

  final String question;
  final String answer;
}

class LeaderboardEntry {
  const LeaderboardEntry({required this.name, required this.faculty, required this.points});

  final String name;
  final String faculty;
  final int points;
}

class AppNotification {
  const AppNotification({required this.title, required this.body, required this.time});

  final String title;
  final String body;
  final String time;
}

