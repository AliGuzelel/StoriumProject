import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_profile.dart';

class UserService {
  static Future<UserProfile?> loadCurrentUser() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return null;
    }

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    if (!doc.exists) {
      return null;
    }

    final data = doc.data()!;

    return UserProfile(
      name: data['username'] ?? '',
      email: data['email'] ?? '',
      gender: data['gender'] ?? 'Not set',
      age: data['age'] ?? 0,
    );
  }
}
