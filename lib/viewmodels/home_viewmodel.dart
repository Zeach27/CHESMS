import 'package:flutter/material.dart';
import '../models/appointment_model.dart';
import '../models/event_model.dart';
import '../services/api_service.dart';
import '../services/database_service.dart';

class HomeViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final DatabaseService _databaseService = DatabaseService();

  List<Event> _events = [];
  List<Appointment> _appointments = [];
  String _announcement = '';

  List<Event> get events => _events;
  List<Appointment> get appointments => _appointments;
  String get announcement => _announcement;

  int get upcomingEventsCount => _events.where((e) => e.date.isAfter(DateTime.now())).length;
  int get completedPrenatalCount => 0; // Mock, would calculate from records
  int get upcomingVaccinesCount => 0; // Mock
  int get completedVaccinesCount => 0; // Mock

  Future<void> loadData(String userId) async {
    _events = await _apiService.fetchEvents();
    _appointments = await _apiService.fetchAppointments(userId);
    _announcement = 'Free vaccination day tomorrow!'; // Mock
    notifyListeners();
  }
}