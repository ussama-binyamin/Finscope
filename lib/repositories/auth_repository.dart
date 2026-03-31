// import 'dart:convert';

// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';

// import '../models/auth_user.dart';

// class AuthRepository {
//   static const String baseUrl = 'https://cb.moversloader.com/Usama/api';

//   Future<AuthUser> signup({
//     required String fullName,
//     required String email,
//     required String password,
//   }) async {
//     final response = await http.post(
//       Uri.parse('$baseUrl/signup.php'),
//       body: {
//         'full_name': fullName,
//         'email': email,
//         'password': password,
//       },
//     );

//     final decoded = jsonDecode(response.body);

//     if (decoded['success'] != true) {
//       throw Exception(decoded['message'] ?? 'Signup failed');
//     }

//     final user = AuthUser.fromJson(decoded['data']);
//     await saveUserSession(user);
//     return user;
//   }

//   Future<AuthUser> login({
//     required String email,
//     required String password,
//   }) async {
//     final response = await http.post(
//       Uri.parse('$baseUrl/login.php'),
//       body: {
//         'email': email,
//         'password': password,
//       },
//     );

//     final decoded = jsonDecode(response.body);

//     if (decoded['success'] != true) {
//       throw Exception(decoded['message'] ?? 'Login failed');
//     }

//     final user = AuthUser.fromJson(decoded['data']);
//     await saveUserSession(user);
//     return user;
//   }

//   Future<String> forgotPassword(String email) async {
//     final response = await http.post(
//       Uri.parse('$baseUrl/forgot_password.php'),
//       body: {
//         'email': email,
//       },
//     );

//     final decoded = jsonDecode(response.body);

//     if (decoded['success'] != true) {
//       throw Exception(decoded['message'] ?? 'Request failed');
//     }

//     return decoded['message'] ?? 'Request submitted';
//   }

//   Future<void> saveUserSession(AuthUser user) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('is_logged_in', true);
//     await prefs.setInt('user_id', user.id);
//     await prefs.setString('full_name', user.fullName);
//     await prefs.setString('email', user.email);
//   }

//   Future<AuthUser?> getSavedUser() async {
//     final prefs = await SharedPreferences.getInstance();
//     final isLoggedIn = prefs.getBool('is_logged_in') ?? false;

//     if (!isLoggedIn) return null;

//     return AuthUser(
//       id: prefs.getInt('user_id') ?? 0,
//       fullName: prefs.getString('full_name') ?? '',
//       email: prefs.getString('email') ?? '',
//     );
//   }

//   Future<void> logout() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('is_logged_in');
//     await prefs.remove('user_id');
//     await prefs.remove('full_name');
//     await prefs.remove('email');
//   }
// }
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/auth_user.dart';

class AuthRepository {
  static const String baseUrl = 'https://cb.moversloader.com/Usama/api';

  Future<AuthUser> signup({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/signup.php'),
      body: {
        'full_name': fullName,
        'email': email,
        'password': password,
      },
    );

    final decoded = jsonDecode(response.body);

    if (decoded['success'] != true) {
      throw Exception(decoded['message'] ?? 'Signup failed');
    }

    final user = AuthUser.fromJson(decoded['data']);
    await saveUserSession(user);
    return user;
  }

  Future<AuthUser> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login.php'),
      body: {
        'email': email,
        'password': password,
      },
    );

    final decoded = jsonDecode(response.body);

    if (decoded['success'] != true) {
      throw Exception(decoded['message'] ?? 'Login failed');
    }

    final user = AuthUser.fromJson(decoded['data']);
    await saveUserSession(user);
    return user;
  }

  Future<String> forgotPassword(String email) async {
    final response = await http.post(
      Uri.parse('$baseUrl/forgot_password.php'),
      body: {
        'email': email,
      },
    );

    final decoded = jsonDecode(response.body);

    if (decoded['success'] != true) {
      throw Exception(decoded['message'] ?? 'Request failed');
    }

    return decoded['message'] ?? 'Request submitted';
  }

  Future<String> requestPasswordReset(String email) async {
    final response = await http.post(
      Uri.parse('$baseUrl/forgot_password.php'),
      body: {
        'email': email,
      },
    );

    final decoded = jsonDecode(response.body);

    if (decoded['success'] != true) {
      throw Exception(decoded['message'] ?? 'Request failed');
    }

    return decoded['data']['reset_link'] ?? '';
  }

  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/reset_password.php'),
      body: {
        'token': token,
        'new_password': newPassword,
      },
    );

    final decoded = jsonDecode(response.body);

    if (decoded['success'] != true) {
      throw Exception(decoded['message'] ?? 'Reset failed');
    }
  }

  Future<void> saveUserSession(AuthUser user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', true);
    await prefs.setInt('user_id', user.id);
    await prefs.setString('full_name', user.fullName);
    await prefs.setString('email', user.email);
  }

  Future<AuthUser?> getSavedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('is_logged_in') ?? false;

    if (!isLoggedIn) return null;

    return AuthUser(
      id: prefs.getInt('user_id') ?? 0,
      fullName: prefs.getString('full_name') ?? '',
      email: prefs.getString('email') ?? '',
    );
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('is_logged_in');
    await prefs.remove('user_id');
    await prefs.remove('full_name');
    await prefs.remove('email');
  }
}
