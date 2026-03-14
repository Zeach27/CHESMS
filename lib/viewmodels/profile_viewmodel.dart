import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/database_service.dart';

class ProfileViewModel extends ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();

  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;

  Future<void> loadUser(String userId) async {
    _isLoading = true;
    notifyListeners();

    _user = await _databaseService.getUser(userId);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateUser(User updatedUser) async {
    await _databaseService.insertUser(updatedUser);
    _user = updatedUser;
    notifyListeners();
  }

  void onNotificationBellClicked() {
    // Placeholder method
  }
}