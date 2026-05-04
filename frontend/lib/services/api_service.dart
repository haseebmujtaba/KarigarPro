import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../models/service.dart';
import '../models/booking.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:5000';

  static Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  static Future<void> _removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  static Map<String, String> _getHeaders({bool needsAuth = false}) {
    final headers = {
      'Content-Type': 'application/json',
    };
    return headers;
  }

  static Future<Map<String, String>> _getAuthHeaders() async {
    final token = await _getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // Auth Methods
  static Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
    String role,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/auth/register'),
        headers: _getHeaders(),
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'role': role,
        }),
      );

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        await _saveToken(data['token']);
        return {
          'success': true,
          'user': User.fromJson(data['user']),
          'token': data['token'],
        };
      } else {
        final error = jsonDecode(response.body)['error'] ?? 'Registration failed';
        return {
          'success': false,
          'error': error,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Network error: $e',
      };
    }
  }

  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/auth/login'),
        headers: _getHeaders(),
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        await _saveToken(data['token']);
        return {
          'success': true,
          'user': User.fromJson(data['user']),
          'token': data['token'],
        };
      } else {
        final error = jsonDecode(response.body)['error'] ?? 'Login failed';
        return {
          'success': false,
          'error': error,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Network error: $e',
      };
    }
  }

  static Future<void> logout() async {
    await _removeToken();
  }

  // Service Methods
  static Future<List<ServiceModel>> getServices() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/services'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => ServiceModel.fromJson(e)).toList();
      } else {
        throw 'Failed to load services';
      }
    } catch (e) {
      throw 'Error: $e';
    }
  }

  static Future<List<ServiceModel>> getMyServices() async {
    try {
      final headers = await _getAuthHeaders();
      final response = await http.get(
        Uri.parse('$baseUrl/api/services/my'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => ServiceModel.fromJson(e)).toList();
      } else {
        throw 'Failed to load services';
      }
    } catch (e) {
      throw 'Error: $e';
    }
  }

  static Future<Map<String, dynamic>> createService(
    String title,
    String description,
    double price,
    String category,
  ) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await http.post(
        Uri.parse('$baseUrl/api/services'),
        headers: headers,
        body: jsonEncode({
          'title': title,
          'description': description,
          'price': price,
          'category': category,
        }),
      );

      if (response.statusCode == 201) {
        return {
          'success': true,
          'message': 'Service created successfully',
        };
      } else {
        final error = jsonDecode(response.body)['error'] ?? 'Failed to create service';
        return {
          'success': false,
          'error': error,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Network error: $e',
      };
    }
  }

  static Future<Map<String, dynamic>> deleteService(int serviceId) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await http.delete(
        Uri.parse('$baseUrl/api/services/$serviceId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': 'Service deleted successfully',
        };
      } else {
        final error = jsonDecode(response.body)['error'] ?? 'Failed to delete service';
        return {
          'success': false,
          'error': error,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Network error: $e',
      };
    }
  }

  // Booking Methods
  static Future<Map<String, dynamic>> createBooking(int serviceId, String bookingDate) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await http.post(
        Uri.parse('$baseUrl/api/bookings'),
        headers: headers,
        body: jsonEncode({
          'service_id': serviceId,
          'booking_date': bookingDate,
        }),
      );

      if (response.statusCode == 201) {
        return {
          'success': true,
          'message': 'Booking created successfully',
        };
      } else {
        final error = jsonDecode(response.body)['error'] ?? 'Failed to create booking';
        return {
          'success': false,
          'error': error,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Network error: $e',
      };
    }
  }

  static Future<List<Booking>> getMyBookings() async {
    try {
      final headers = await _getAuthHeaders();
      final response = await http.get(
        Uri.parse('$baseUrl/api/bookings/my'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => Booking.fromJson(e)).toList();
      } else {
        throw 'Failed to load bookings';
      }
    } catch (e) {
      throw 'Error: $e';
    }
  }

  static Future<List<Booking>> getProviderBookings() async {
    try {
      final headers = await _getAuthHeaders();
      final response = await http.get(
        Uri.parse('$baseUrl/api/bookings/provider'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => Booking.fromJson(e)).toList();
      } else {
        throw 'Failed to load bookings';
      }
    } catch (e) {
      throw 'Error: $e';
    }
  }

  static Future<Map<String, dynamic>> updateBookingStatus(int bookingId, String status) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await http.patch(
        Uri.parse('$baseUrl/api/bookings/$bookingId/status'),
        headers: headers,
        body: jsonEncode({
          'status': status,
        }),
      );

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': 'Booking status updated',
        };
      } else {
        final error = jsonDecode(response.body)['error'] ?? 'Failed to update status';
        return {
          'success': false,
          'error': error,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Network error: $e',
      };
    }
  }
}
