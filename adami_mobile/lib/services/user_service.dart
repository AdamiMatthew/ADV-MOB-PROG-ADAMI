import 'dart:convert';
import 'package:http/http.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants.dart';
 
class UserService {
  Map<String, dynamic> data = {};
 
    Future<Map<String, dynamic>> loginUser(String email, String password) async {
      try {
        print('Attempting login...');
        print('Host: $host');
        print('Email: $email');
        
        Response response = await post(
          Uri.parse('$host/api/users/login'),
          headers: {
            'Content-Type': 'application/json',
          },
          body: jsonEncode({"email": email, "password": password}),
        );
        
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');

        if (response.statusCode == 200) {
          data = jsonDecode(response.body);
          return data;
        } else {
          throw Exception('Failed to load data: ${response.statusCode}');
        }
      } catch (e) {
        print('Login error: $e');
        throw Exception('Login failed: $e');
      }
    }

  /// **Register User**
 //user_service
 Future<Map<String, dynamic>> registerUser(Map<String, dynamic> userData) async {
  Response response = await post(
    Uri.parse('$host/api/users/register'), // make sure this matches your backend route
    body: userData,
  );

  if (response.statusCode == 201) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to register user: ${response.body}');
  }
}
 
  // Save data into SharedPreferences
  /// Save User Data to SharedPreferences
  Future<void> saveUserData(Map<String, dynamic> userData) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('firstName', userData['firstName'] ?? '');
    await prefs.setString('lastName', userData['lastName'] ?? '');
    await prefs.setString('email', userData['email'] ?? '');
    await prefs.setString('token', userData['token'] ?? '');
    await prefs.setString('type', userData['type'] ?? '');
  }
 
  /// Retrieve User Data from SharedPreferences
  Future<Map<String, dynamic>> getUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return {
      'firstName': prefs.getString('firstName') ?? '',
      'lastName': prefs.getString('lastName') ?? '',
      'email': prefs.getString('email') ?? '',
      'token': prefs.getString('token') ?? '',
      'type': prefs.getString('type') ?? '',
    };
  }
 
  /// Check if User is Logged In
  Future<bool> isLoggedIn() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token') != null;
  }
 
  /// Logout and Clear User Data
  Future<void> logout() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      
      // Clear all stored user data
      await prefs.remove('firstName');
      await prefs.remove('lastName');
      await prefs.remove('email');
      await prefs.remove('token');
      await prefs.remove('type');
      
      // Also clear all data as a fallback
      await prefs.clear();
      
      // Clear the local data map
      data.clear();
      
      print('User data cleared successfully');
    } catch (e) {
      print('Error during logout: $e');
      throw Exception('Logout failed: $e');
    }
  }
}
