import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoading = false;
  String _userRole = 'Student'; 
  String _currentUserEmail = ''; // NEW: Track who is logged in

  bool get isLoading => _isLoading;
  String get userRole => _userRole;
  String get currentUserEmail => _currentUserEmail; 

  String _encryptPassword(String password) {
    var bytes = utf8.encode(password);
    return sha256.convert(bytes).toString();
  }

  Future<bool> register(String email, String password, String role) async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1)); 
    final prefs = await SharedPreferences.getInstance();
    
    await prefs.setString('email', email);
    await prefs.setString('password', _encryptPassword(password));
    await prefs.setString('role', role); 
    
    _currentUserEmail = email; // Set the active user
    _userRole = role;

    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1)); 
    final prefs = await SharedPreferences.getInstance();
    
    String? storedEmail = prefs.getString('email');
    String? storedPassword = prefs.getString('password');
    String? storedRole = prefs.getString('role'); 
    
    _isLoading = false;
    notifyListeners();

    if (storedEmail == email && storedPassword == _encryptPassword(password)) {
      _userRole = storedRole ?? 'Student'; 
      _currentUserEmail = email; // Set the active user
      return true;
    }
    return false;
  }
}