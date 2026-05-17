class MoodModel {
  final String id;
  final MoodType mood;
  final DateTime timestamp;
  final String color;

  MoodModel({
    required this.id,
    required this.mood,
    required this.timestamp,
    required this.color,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mood': mood.name,
      'timestamp': timestamp.toIso8601String(),
      'color': color,
    };
  }

  factory MoodModel.fromJson(Map<String, dynamic> json) {
    return MoodModel(
      id: json['id'],
      mood: MoodType.values.firstWhere((e) => e.name == json['mood']),
      timestamp: DateTime.parse(json['timestamp']),
      color: json['color'],
    );
  }
}

enum MoodType { happy, neutral, sad, excited }

extension MoodTypeExtension on MoodType {
  String get displayName {
    switch (this) {
      case MoodType.happy:
        return 'Happy';
      case MoodType.neutral:
        return 'Neutral';
      case MoodType.sad:
        return 'Sad';
      case MoodType.excited:
        return 'Excited';
    }
  }

  String get colorHex {
    switch (this) {
      case MoodType.happy:
        return '#FFD700';
      case MoodType.neutral:
        return '#87CEEB';
      case MoodType.sad:
        return '#6A5ACD';
      case MoodType.excited:
        return '#FF6B6B';
    }
  }
}
