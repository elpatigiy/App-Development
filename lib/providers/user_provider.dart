import 'package:flutter/material.dart';
import '../services/insforge_service.dart';

enum UserRole { farmer, buyer, driver, admin }

class UserProvider extends ChangeNotifier {
  final InsForgeService _insforge = InsForgeService();

  // =========================
  // AUTH STATE
  // =========================

  bool isAuthenticated = false;
  bool isLoading = false;
  bool needsVerification = false;
  String? verificationEmail;

  UserRole? selectedRole;

  // =========================
  // USER PROFILE
  // =========================

  String? userId;

  String fullName = 'Marcus Vellum';

  String businessAddress =
      'Green Valley Estates, Plot 42-B';

  String location = 'Ogun State, Nigeria';

  String profilePictureUrl =
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200';

  String joinedDate = 'Oct 2021';

  List<String> primaryCommodities = [
    'Maize',
    'Cocoa',
    'Arabica Coffee',
  ];

  // =========================
  // NAVIGATION
  // =========================

  int navigationIndex = 0;

  // =========================
  // ROLE MANAGEMENT
  // =========================

  void setRole(UserRole role) {
    selectedRole = role;

    // Reset navigation when switching roles
    navigationIndex = 0;

    notifyListeners();
  }

  // =========================
  // NAVIGATION MANAGEMENT
  // =========================

  void setNavigationIndex(int index) {
    navigationIndex = index;
    notifyListeners();
  }

  void resetNavigation() {
    navigationIndex = 0;
    notifyListeners();
  }

  // =========================
  // SIGN UP
  // =========================

  Future<String?> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      // =====================
      // TEST USER OVERRIDE
      // =====================
      if (email.toLowerCase() == 'test@gmail.com' && password == 'tes123') {
        isAuthenticated = true;
        needsVerification = false;
        fullName = name ?? 'TestUser';
        userId = 'test-001';
        // Keep the currently selected role if one was chosen, otherwise default to farmer
        selectedRole = selectedRole ?? UserRole.farmer;
        navigationIndex = 0;
        isLoading = false;
        notifyListeners();
        return null;
      }

      final result = await _insforge.signUp(
        email: email,
        password: password,
        name: name,
      );

      isLoading = false;

      // Handle Error
      if (result['error'] != null) {
        notifyListeners();
        return result['error'];
      }

      final data = result['data'];

      if (data['requireEmailVerification'] == true) {
        needsVerification = true;
        verificationEmail = email;
        if (name != null) fullName = name;
        notifyListeners();
        return null; // No error, but needs verification
      }

      userId = data['user']['id'];

      if (name != null && name.trim().isNotEmpty) {
        fullName = name;
      }

      // Setup Initial Profile
      await _insforge.updateProfile({
        'role': selectedRole?.name ?? 'farmer',
        'full_name': fullName,
        'business_address': businessAddress,
        'location': location,
        'profile_picture_url': profilePictureUrl,
        'commodities': primaryCommodities,
      });

      isAuthenticated = true;
      needsVerification = false;

      notifyListeners();

      return null;
    } catch (e) {
      isLoading = false;
      notifyListeners();

      return 'An unexpected error occurred during sign up.';
    }
  }

  // =========================
  // EMAIL VERIFICATION
  // =========================

  Future<String?> verifyOtp(String otp) async {
    if (verificationEmail == null) return 'No email to verify.';

    try {
      isLoading = true;
      notifyListeners();

      final result = await _insforge.verifyEmail(
        email: verificationEmail!,
        otp: otp,
      );

      isLoading = false;

      if (result['error'] != null) {
        notifyListeners();
        return result['error'];
      }

      final data = result['data'];
      userId = data['user']['id'];

      // Setup Initial Profile after verification
      await _insforge.updateProfile({
        'role': selectedRole?.name ?? 'farmer',
        'full_name': fullName,
        'business_address': businessAddress,
        'location': location,
        'profile_picture_url': profilePictureUrl,
        'commodities': primaryCommodities,
      });

      isAuthenticated = true;
      needsVerification = false;
      notifyListeners();

      return null;
    } catch (e) {
      isLoading = false;
      notifyListeners();
      return 'Failed to verify code.';
    }
  }

  Future<String?> resendOtp() async {
    if (verificationEmail == null) return 'No email to verify.';

    try {
      final result = await _insforge.resendVerificationEmail(
        email: verificationEmail!,
      );

      if (result['error'] != null) {
        return result['error'];
      }

      return null;
    } catch (e) {
      return 'Failed to resend code.';
    }
  }

  // =========================
  // LOGIN
  // =========================

  Future<String?> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      // =====================
      // ADMIN OVERRIDE
      // =====================

      if (email.toLowerCase() == 'admin' &&
          password == 'Agricconnectadmin') {
        isAuthenticated = true;
        selectedRole = UserRole.admin;
        fullName = 'System Administrator';
        userId = 'admin-001';
        navigationIndex = 0;
        notifyListeners();
        return null;
      }

      // =====================
      // TEST USER OVERRIDE
      // =====================

      if (email.toLowerCase() == 'test@gmail.com' && password == 'tes123') {
        isAuthenticated = true;
        // Keep the currently selected role if one was chosen, otherwise default to farmer
        selectedRole = selectedRole ?? UserRole.farmer;
        fullName = 'TestUser';
        userId = 'test-001';
        navigationIndex = 0;
        notifyListeners();
        return null;
      }

      isLoading = true;
      notifyListeners();

      final result = await _insforge.signIn(
        email: email,
        password: password,
      );

      isLoading = false;

      // Handle Error
      if (result['error'] != null) {
        notifyListeners();
        return result['error'];
      }

      final data = result['data'];

      final user = data['user'];

      userId = user['id'];

      final profile = user['profile'];

      if (profile != null) {
        fullName =
            profile['full_name'] ?? fullName;

        businessAddress =
            profile['business_address'] ??
                businessAddress;

        location =
            profile['location'] ?? location;

        profilePictureUrl =
            profile['profile_picture_url'] ??
                profilePictureUrl;

        // Role Mapping
        final role = profile['role'];

        if (role != null) {
          selectedRole =
              _mapRoleFromString(role);
        }

        // Commodities
        if (profile['commodities'] != null) {
          primaryCommodities =
          List<String>.from(
            profile['commodities'],
          );
        }
      }

      isAuthenticated = true;

      navigationIndex = 0;

      notifyListeners();

      return null;
    } catch (e) {
      isLoading = false;

      notifyListeners();

      return 'An unexpected error occurred during login.';
    }
  }

  // =========================
  // LOGOUT
  // =========================

  Future<void> logout() async {
    try {
      await _insforge.signOut();
    } catch (_) {}

    // Reset Auth State
    isAuthenticated = false;

    selectedRole = null;

    navigationIndex = 0;

    userId = null;

    // Reset User Profile
    fullName = 'Marcus Vellum';

    businessAddress =
    'Green Valley Estates, Plot 42-B';

    location = 'Ogun State, Nigeria';

    profilePictureUrl =
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200';

    joinedDate = 'Oct 2021';

    primaryCommodities = [
      'Maize',
      'Cocoa',
      'Arabica Coffee',
    ];

    notifyListeners();
  }

  // =========================
  // PROFILE UPDATE
  // =========================

  Future<String?> updateProfile({
    required String newFullName,
    required String newBusinessAddress,
    required String newLocation,
    String? newProfilePictureUrl,
    List<String>? newCommodities,
  }) async {
    try {
      isLoading = true;

      notifyListeners();

      final profileData = {
        'full_name': newFullName,
        'business_address':
        newBusinessAddress,
        'location': newLocation,
        if (newProfilePictureUrl != null)
          'profile_picture_url':
          newProfilePictureUrl,
        if (newCommodities != null)
          'commodities':
          newCommodities,
      };

      final result = await _insforge
          .updateProfile(profileData);

      isLoading = false;

      if (result['error'] != null) {
        notifyListeners();

        return result['error'];
      }

      // Update Local State
      fullName = newFullName;

      businessAddress =
          newBusinessAddress;

      location = newLocation;

      if (newProfilePictureUrl != null) {
        profilePictureUrl =
            newProfilePictureUrl;
      }

      if (newCommodities != null) {
        primaryCommodities =
            newCommodities;
      }

      notifyListeners();

      return null;
    } catch (e) {
      isLoading = false;

      notifyListeners();

      return 'Failed to update profile.';
    }
  }

  // =========================
  // SOCIAL AUTH
  // =========================

  Future<String?> startSocialAuth(
      String provider,
      ) async {
    try {
      final url =
      await _insforge.getOAuthUrl(
        provider,
      );

      if (url != null) {
        return '''
Mock OAuth Flow:

Open the following URL to continue authentication:

$url
''';
      }

      return 'Could not generate OAuth URL.';
    } catch (e) {
      return 'Failed to start social authentication.';
    }
  }

  // =========================
  // ROLE HELPER
  // =========================

  UserRole _mapRoleFromString(
      String role,
      ) {
    switch (role.toLowerCase()) {
      case 'farmer':
        return UserRole.farmer;

      case 'buyer':
        return UserRole.buyer;

      case 'driver':
        return UserRole.driver;

      case 'admin':
        return UserRole.admin;

      default:
        return UserRole.farmer;
    }
  }

  // =========================
  // GETTERS
  // =========================

  bool get isAdmin =>
      selectedRole == UserRole.admin;

  bool get isFarmer =>
      selectedRole == UserRole.farmer;

  bool get isBuyer =>
      selectedRole == UserRole.buyer;

  bool get isDriver =>
      selectedRole == UserRole.driver;
}