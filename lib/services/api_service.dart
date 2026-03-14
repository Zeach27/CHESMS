import '../models/event_model.dart';
import '../models/appointment_model.dart';

class ApiService {
  static const String baseUrl = 'https://api.example.com'; // Replace with actual API URL

  // Mock data for now
  Future<List<Event>> fetchEvents() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return [
      Event(
        id: '1',
        title: 'Free Vaccination Day',
        date: DateTime.now().add(const Duration(days: 7)),
        location: 'Barangay Health Center',
        description: 'Get your COVID-19 booster shots for free.',
      ),
      Event(
        id: '2',
        title: 'Medical Mission',
        date: DateTime.now().add(const Duration(days: 14)),
        location: 'Barangay Hall',
        description: 'Free medical check-ups and consultations.',
      ),
    ];
  }

  Future<List<Appointment>> fetchAppointments(String userId) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return [
      Appointment(
        id: '1',
        userId: userId,
        type: 'Prenatal',
        date: DateTime.now().add(const Duration(days: 3)),
        healthWorker: 'Dr. Maria Santos',
        location: 'Barangay Health Center',
        status: 'Upcoming',
      ),
    ];
  }

  // Real API call example (commented out)
  /*
  Future<List<Event>> fetchEvents() async {
    final response = await http.get(Uri.parse('$baseUrl/events'));
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Event.fromMap(json)).toList();
    } else {
      throw Exception('Failed to load events');
    }
  }
  */
}