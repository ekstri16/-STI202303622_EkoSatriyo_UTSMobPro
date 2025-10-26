import 'package:flutter/material.dart';

class Event {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final TimeOfDay time;
  final String category;
  final List<String> photos;
  final String? videoUrl;
  final DateTime createdAt;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.category,
    this.photos = const [],
    this.videoUrl,
    required this.createdAt,
  });

  // Convert Event to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'time': '${time.hour}:${time.minute}',
      'category': category,
      'photos': photos,
      'videoUrl': videoUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Create Event from JSON
  factory Event.fromJson(Map<String, dynamic> json) {
    final timeParts = json['time'].split(':');
    return Event(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      date: DateTime.parse(json['date']),
      time: TimeOfDay(
        hour: int.parse(timeParts[0]),
        minute: int.parse(timeParts[1]),
      ),
      category: json['category'],
      photos: List<String>.from(json['photos'] ?? []),
      videoUrl: json['videoUrl'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  // Create a copy of Event with updated fields
  Event copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    TimeOfDay? time,
    String? category,
    List<String>? photos,
    String? videoUrl,
    DateTime? createdAt,
  }) {
    return Event(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      time: time ?? this.time,
      category: category ?? this.category,
      photos: photos ?? this.photos,
      videoUrl: videoUrl ?? this.videoUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'Event(id: $id, title: $title, category: $category, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Event && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

// Event categories
class EventCategory {
  static const String seminar = 'Seminar';
  static const String birthday = 'Ulang Tahun';
  static const String campus = 'Kegiatan Kampus';
  static const String general = 'Acara Umum';
  static const String workshop = 'Workshop';
  static const String competition = 'Kompetisi';

  static List<String> get all => [
    seminar,
    birthday,
    campus,
    general,
    workshop,
    competition,
  ];

  static String getIcon(String category) {
    switch (category) {
      case seminar:
        return '🎓';
      case birthday:
        return '🎂';
      case campus:
        return '🏫';
      case general:
        return '🎉';
      case workshop:
        return '📚';
      case competition:
        return '🏆';
      default:
        return '📅';
    }
  }
}
