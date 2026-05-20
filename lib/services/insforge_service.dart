import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:math';
import 'package:crypto/crypto.dart';

class InsForgeService {
  static const String baseUrl = 'https://tf66hdvr.us-east.insforge.app';
  static const String anonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NTY3OC0xMjM0LTU2NzgtOTBhYi1jZGVmMTIzNDU2NzgiLCJlbWFpbCI6ImFub25AaW5zZm9yZ2UuY29tIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgzMzU2MTh9.e-VrcAZQv9DG53ioZ1ohOh8M1Kyj_FekLzjpgvtAuPE';
  
  final _storage = const FlutterSecureStorage();

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $anonKey',
  };

  Future<Map<String, dynamic>> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/auth/users?client_type=mobile'),
      headers: _headers,
      body: jsonEncode({
        'email': email,
        'password': password,
        if (name != null) 'name': name,
      }),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      if (data['accessToken'] != null) {
        await _storage.write(key: 'accessToken', value: data['accessToken']);
        await _storage.write(key: 'refreshToken', value: data['refreshToken']);
      }
      return {'data': data, 'error': null};
    } else {
      return {'data': null, 'error': data['message'] ?? 'Signup failed'};
    }
  }

  Future<Map<String, dynamic>> verifyEmail({
    required String email,
    required String otp,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/auth/email/verify'),
      headers: _headers,
      body: jsonEncode({
        'email': email,
        'otp': otp,
      }),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      if (data['accessToken'] != null) {
        await _storage.write(key: 'accessToken', value: data['accessToken']);
        await _storage.write(key: 'refreshToken', value: data['refreshToken']);
      }
      return {'data': data, 'error': null};
    } else {
      return {'data': null, 'error': data['message'] ?? 'Verification failed'};
    }
  }

  Future<Map<String, dynamic>> resendVerificationEmail({
    required String email,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/auth/email/resend'),
      headers: _headers,
      body: jsonEncode({
        'email': email,
      }),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return {'data': data, 'error': null};
    } else {
      return {'data': null, 'error': data['message'] ?? 'Failed to resend verification email'};
    }
  }

  Future<Map<String, dynamic>> signIn({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/auth/sessions?client_type=mobile'),
      headers: _headers,
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      await _storage.write(key: 'accessToken', value: data['accessToken']);
      await _storage.write(key: 'refreshToken', value: data['refreshToken']);
      return {'data': data, 'error': null};
    } else {
      return {'data': null, 'error': data['message'] ?? 'Login failed'};
    }
  }

  Future<void> signOut() async {
    final token = await _storage.read(key: 'accessToken');
    if (token != null) {
      await http.post(
        Uri.parse('$baseUrl/api/auth/logout'),
        headers: {
          ..._headers,
          'Authorization': 'Bearer $token',
        },
      );
    }
    await _storage.deleteAll();
  }

  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> profile) async {
    final token = await _storage.read(key: 'accessToken');
    if (token == null) return {'data': null, 'error': 'Not authenticated'};

    final response = await http.patch(
      Uri.parse('$baseUrl/api/auth/profiles/current'),
      headers: {
        ..._headers,
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'profile': profile}),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return {'data': data, 'error': null};
    } else {
      return {'data': null, 'error': data['message'] ?? 'Profile update failed'};
    }
  }

  // --- Database Operations ---

  Future<Map<String, dynamic>> getListings() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/db/listings?select=*'),
      headers: _headers,
    );
    final data = jsonDecode(response.body);
    return {'data': data, 'error': response.statusCode == 200 ? null : 'Failed to fetch listings'};
  }

  Future<Map<String, dynamic>> createListing(Map<String, dynamic> listing) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/db/listings'),
      headers: _headers,
      body: jsonEncode(listing),
    );
    final data = jsonDecode(response.body);
    return {'data': data, 'error': (response.statusCode == 200 || response.statusCode == 201) ? null : 'Failed to create listing'};
  }

  Future<Map<String, dynamic>> createBuyerRequest(Map<String, dynamic> request) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/db/buyer_requests'),
      headers: _headers,
      body: jsonEncode(request),
    );
    final data = jsonDecode(response.body);
    return {'data': data, 'error': (response.statusCode == 200 || response.statusCode == 201) ? null : 'Failed to create request'};
  }

  Future<Map<String, dynamic>> getSettings() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/db/settings?select=*'),
      headers: _headers,
    );
    final data = jsonDecode(response.body);
    return {'data': data, 'error': response.statusCode == 200 ? null : 'Failed to fetch settings'};
  }

  Future<Map<String, dynamic>> getLogisticsJobs() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/db/logistics?select=*'),
      headers: _headers,
    );
    final data = jsonDecode(response.body);
    return {'data': data, 'error': response.statusCode == 200 ? null : 'Failed to fetch logistics jobs'};
  }

  // PKCE Helper for OAuth
  String _generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-._~';
    final random = Random.secure();
    return List.generate(length, (index) => chars[random.nextInt(chars.length)]).join();
  }

  String _generateCodeChallenge(String verifier) {
    var bytes = utf8.encode(verifier);
    var digest = sha256.convert(bytes);
    return base64Url.encode(digest.bytes).replaceAll('=', '');
  }

  Future<String?> getOAuthUrl(String provider) async {
    final verifier = _generateRandomString(64);
    await _storage.write(key: 'oauth_verifier', value: verifier);
    
    final challenge = _generateCodeChallenge(verifier);
    
    // In a real app, you would handle the callback URL (e.g. myapp://callback)
    final redirectUri = 'agritrade://callback';
    
    final url = '$baseUrl/api/auth/oauth/$provider?redirect_uri=$redirectUri&code_challenge=$challenge';
    return url;
  }
}

