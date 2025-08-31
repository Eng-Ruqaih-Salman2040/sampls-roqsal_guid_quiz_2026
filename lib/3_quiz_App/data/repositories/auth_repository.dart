import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
// import 'package:quizapp/data/model/user.dart';
// import 'package:quizapp/utility/api.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/model/user.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/utility/api.dart';

class AuthRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<UserModel> signIn(String email, String password) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return await getUserData(email);
    } on FirebaseAuthException catch (e) {
      throw AuthException(e.message ?? 'Authentication failed');
    }
  }

  // Future<UserModel> signUp(String email, String password, String username) async {
  //   try {
  //     await _firebaseAuth.createUserWithEmailAndPassword(
  //       email: email,
  //       password: password,
  //     );
  //
  //     final response = await http.post(
  //       Uri.parse(Api.register),
  //       body: json.encode({
  //         'email': email,
  //         'password': password,
  //         'username': username,
  //       }),
  //       headers: {'Content-Type': 'application/json'},
  //     );
  //
  //     if (response.statusCode != 200) {
  //       final error = json.decode(response.body)['error'] ?? 'Registration failed';
  //       throw AuthException(error);
  //     }
  //
  //     final userData = json.decode(response.body);
  //     return UserModel(
  //       id: userData['user_id'],
  //       email: email,
  //       username: username,
  //     );
  //   } on FirebaseAuthException catch (e) {
  //     throw AuthException(e.message ?? 'Registration failed');
  //   }
  // }
  Future<UserModel> signUp(String email, String password, String username) async {
    try {
      UserCredential credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Debug print
      print("Firebase user created: ${credential.user?.uid}");

      // Save to MySQL
      final response = await http.post(
        Uri.parse(Api.register),
        body: json.encode({
          'email': email,
          'username': username,
          // Don't send password to your server
        }),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return UserModel(
          id: data['user']['id'],
          email: email,
          username: username,
        );
      } else {
        // Delete Firebase user if MySQL fails
        await credential.user?.delete();
        throw AuthException('Server error: ${response.body}');
      }
    } on FirebaseAuthException catch (e) {
      // Handle specific Firebase errors
      String message;
      switch (e.code) {
        case 'email-already-in-use':
          message = 'Email already registered';
          break;
        case 'invalid-email':
          message = 'Invalid email address';
          break;
        case 'weak-password':
          message = 'Password should be at least 6 characters';
          break;
        default:
          message = 'Authentication failed: ${e.message}';
      }
      throw AuthException(message);
    } catch (e) {
      throw AuthException('Registration failed: ${e.toString()}');
    }
  }
  Future<UserModel> getUserData(String email) async {
    final response = await http.post(
      Uri.parse(Api.login),
      body: json.encode({'email': email}),
      headers: {'Content-Type': 'application/json'},
    );
    
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch user data');
    }
    
    final userData = json.decode(response.body);
    return UserModel(
      id: userData['user_id'],
      email: email,
      username: userData['username'],
    );
  }

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}

class AuthException implements Exception {
  final String message;
  AuthException(this.message);
  
  @override
  String toString() => message;
}