import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_profile.dart';

class AuthService {
  AuthService({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _auth = auth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  User? get currentUser => _auth.currentUser;

  Future<UserCredential> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await _firestore.collection('users').doc(credential.user!.uid).set({
      'name': name.trim(),
      'email': email.trim(),
      'instagram': '',
      'photoUrl': '',
    });
    return credential;
  }

  Future<UserCredential> login({
    required String email,
    required String password,
  }) =>
      _auth.signInWithEmailAndPassword(email: email.trim(), password: password);

  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email.trim());

  Future<UserProfile?> getProfile() async {
    final user = currentUser;
    if (user == null) return null;
    final snapshot = await _firestore.collection('users').doc(user.uid).get();
    final data = snapshot.data();
    return data == null ? null : UserProfile.fromMap(data);
  }

  Future<void> updateProfile({
    required String name,
    required String instagram,
  }) async {
    final user = currentUser;
    if (user == null) throw StateError('No active user.');
    await _firestore.collection('users').doc(user.uid).update({
      'name': name.trim(),
      'instagram': instagram.trim(),
    });
  }

  Future<void> signOut() => _auth.signOut();
}
