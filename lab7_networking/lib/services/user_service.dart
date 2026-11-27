
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/random_user.dart';

class UserService {
  static Future<RandomUser> fetchRandomUser() async {
    final response = await http
        .get(Uri.parse('https://randomuser.me/api/'))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Failed to load user');
    }

    final data = jsonDecode(response.body);

    if (data is! Map<String, dynamic>) {
      throw const FormatException('Invalid response data');
    }

    final results = data['results'];

    if (results == null ||
        results is! List ||
        results.isEmpty ||
        results.first is! Map<String, dynamic>) {
      throw const FormatException('No user data returned');
    }

    final userData = results.first as Map<String, dynamic>;

    return RandomUser.fromJson(userData);
  }
}
