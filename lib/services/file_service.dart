import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/event.dart';

class FileService {
  static const String _fileName = 'events.json';

  // Get the file path for storing events
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  // Get the file reference
  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/$_fileName');
  }

  // Save events to file
  Future<void> saveEvents(List<Event> events) async {
    try {
      final file = await _localFile;
      final jsonList = events.map((event) => event.toJson()).toList();
      final jsonString = json.encode(jsonList);
      await file.writeAsString(jsonString);
    } catch (e) {
      print('Error saving events: $e');
      throw Exception('Failed to save events');
    }
  }

  // Load events from file
  Future<List<Event>> loadEvents() async {
    try {
      final file = await _localFile;

      // Check if file exists
      if (!await file.exists()) {
        return [];
      }

      final contents = await file.readAsString();
      final jsonList = json.decode(contents) as List;

      return jsonList.map((json) => Event.fromJson(json)).toList();
    } catch (e) {
      print('Error loading events: $e');
      return [];
    }
  }

  // Add a single event
  Future<void> addEvent(Event event) async {
    final events = await loadEvents();
    events.add(event);
    await saveEvents(events);
  }

  // Update an event
  Future<void> updateEvent(Event updatedEvent) async {
    final events = await loadEvents();
    final index = events.indexWhere((event) => event.id == updatedEvent.id);

    if (index != -1) {
      events[index] = updatedEvent;
      await saveEvents(events);
    } else {
      throw Exception('Event not found');
    }
  }

  // Delete an event
  Future<void> deleteEvent(String eventId) async {
    final events = await loadEvents();
    events.removeWhere((event) => event.id == eventId);
    await saveEvents(events);
  }

  // Clear all events
  Future<void> clearAllEvents() async {
    await saveEvents([]);
  }

  // Get events by category
  Future<List<Event>> getEventsByCategory(String category) async {
    final events = await loadEvents();
    return events.where((event) => event.category == category).toList();
  }

  // Get upcoming events
  Future<List<Event>> getUpcomingEvents() async {
    final events = await loadEvents();
    final now = DateTime.now();

    return events.where((event) => event.date.isAfter(now)).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  // Get past events
  Future<List<Event>> getPastEvents() async {
    final events = await loadEvents();
    final now = DateTime.now();

    return events.where((event) => event.date.isBefore(now)).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }
}
