import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../config/env.dart';

class AuthService {
  static final GoogleSignIn _googleSignIn =
      GoogleSignIn(
    serverClientId:
        Env.googleServerClientId,
  );

  // =========================
  // GOOGLE SIGN IN
  // =========================
  static Future<User?> signInWithGoogle() async {
    try {
      if (Firebase.apps.isEmpty) {
        throw Exception(
          'Firebase belum dikonfigurasi',
        );
      }

      // =========================
      // WEB
      // =========================
      if (kIsWeb) {
        final provider =
            GoogleAuthProvider();

        final result =
            await FirebaseAuth.instance
                .signInWithPopup(
          provider,
        );

        return result.user;
      }

      // =========================
      // MOBILE
      // =========================

      // Paksa logout dulu
      // supaya selalu muncul pilih akun
      await _googleSignIn.signOut();

      final GoogleSignInAccount?
          googleUser =
          await _googleSignIn.signIn();

      // User cancel login
      if (googleUser == null) {
        return null;
      }

      final GoogleSignInAuthentication
          googleAuth =
          await googleUser
              .authentication;

      final credential =
          GoogleAuthProvider.credential(
        accessToken:
            googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential =
          await FirebaseAuth.instance
              .signInWithCredential(
        credential,
      );

      debugPrint(
        'Google Login Success: ${userCredential.user?.email}',
      );

      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      debugPrint(
        'FirebaseAuthException: ${e.code}',
      );

      throw Exception(
        'Firebase Auth Error: ${e.message}',
      );
    } catch (e) {
      debugPrint(
        'Google Sign In Error: $e',
      );

      throw Exception(
        'Google Sign-In gagal',
      );
    }
  }

  // =========================
  // SIGN OUT
  // =========================
  static Future<void> signOut() async {
    try {
      if (!kIsWeb) {
        await _googleSignIn.signOut();
      }

      await FirebaseAuth.instance
          .signOut();

      debugPrint(
        'Logout berhasil',
      );
    } catch (e) {
      debugPrint(
        'Logout error: $e',
      );
    }
  }
}