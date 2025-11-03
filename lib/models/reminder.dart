class Reminder {
  final int id;
  final String title;
  final String description;
  final DateTime scheduledTime;

  Reminder({
    required this.id,
    required this.title,
    required this.description,
    required this.scheduledTime,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'scheduledTime': scheduledTime.toIso8601String(),
  };

  factory Reminder.fromJson(Map<String, dynamic> json) => Reminder(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    scheduledTime: DateTime.parse(json['scheduledTime']),
  );
}
