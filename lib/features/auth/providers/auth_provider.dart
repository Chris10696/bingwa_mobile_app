import 'package:flutter/material.dart';

// Simple User Model for demo
class DemoUser {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final String tillNumber;
  
  DemoUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.tillNumber,
  });
}

class AuthProvider extends ChangeNotifier {
  DemoUser? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isLoggedIn = false;
  
  // Getters
  DemoUser? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _isLoggedIn;
  
  // Login with mock data
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock successful login
    if (email.isNotEmpty && password.isNotEmpty) {
      _currentUser = DemoUser(
        id: 'demo_001',
        name: 'Crispin',
        email: email,
        phoneNumber: '+254700123456',
        tillNumber: 'K123456',
      );
      _isLoggedIn = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _errorMessage = 'Please enter email and password';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
  
  // Register with mock data
  Future<bool> register({
    required String name,
    required String email,
    required String phoneNumber,
    required String tillNumber,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock successful registration
    _currentUser = DemoUser(
      id: 'demo_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      phoneNumber: phoneNumber,
      tillNumber: tillNumber,
    );
    _isLoggedIn = true;
    _isLoading = false;
    notifyListeners();
    return true;
  }
  
  // Logout
  void logout() {
    _currentUser = null;
    _isLoggedIn = false;
    notifyListeners();
  }
  
  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}