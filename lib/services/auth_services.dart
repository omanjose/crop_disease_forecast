import 'dart:convert';
import 'package:crop_disease_forecast/services/storage_service.dart';
import 'package:uuid/uuid.dart';
import '../models/user_model.dart';

class AuthService {
  static const String _usersKey = 'users';
  static const String _currentUserKey = 'current_user';

  final _uuid = const Uuid();
  final _storage = StorageService();

  Future<UserModel> login(String email, String password) async {
    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

      final users = await _getAllUsers();
      final user = users.firstWhere(
            (u) => u.email == email,
        orElse: () => throw Exception('User not found'),
      );

      // In production, verify password hash
      final storedPassword = await _storage.getString('password_${user.id}');
      if (storedPassword != password) {
        throw Exception('Invalid password');
      }

      await _storage.setString(_currentUserKey, user.id);
      return user;
    } catch (e) {
      throw Exception('Login failed: ${e.toString()}');
    }
  }

  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String farmLocation,
  }) async {
    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

      final users = await _getAllUsers();

      // Check if email already exists
      if (users.any((u) => u.email == email)) {
        throw Exception('Email already registered');
      }

      final user = UserModel(
        id: _uuid.v4(),
        name: name,
        email: email,
        phone: phone,
        farmLocation: farmLocation,
        createdAt: DateTime.now(),
      );

      users.add(user);
      await _saveAllUsers(users);
      await _storage.setString('password_${user.id}', password);
      await _storage.setString(_currentUserKey, user.id);

      return user;
    } catch (e) {
      throw Exception('Sign up failed: ${e.toString()}');
    }
  }

  Future<UserModel?> getCurrentUser() async {
    try {
      final userId = await _storage.getString(_currentUserKey);
      if (userId == null) return null;

      final users = await _getAllUsers();
      return users.firstWhere(
            (u) => u.id == userId,
        orElse: () => throw Exception('User not found'),
      );
    } catch (e) {
      return null;
    }
  }

  Future<void> logout() async {
    await _storage.remove(_currentUserKey);
  }

  Future<List<UserModel>> _getAllUsers() async {
    try {
      final usersJson = await _storage.getString(_usersKey);
      if (usersJson == null) return [];

      final List<dynamic> usersList = json.decode(usersJson);
      return usersList.map((json) => UserModel.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> _saveAllUsers(List<UserModel> users) async {
    final usersJson = json.encode(users.map((u) => u.toJson()).toList());
    await _storage.setString(_usersKey, usersJson);
  }
}