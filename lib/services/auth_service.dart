  import 'package:cloud_firestore/cloud_firestore.dart';
  import 'package:firebase_auth/firebase_auth.dart';

  class AuthService {
    AuthService._internal();

    static final AuthService instance = AuthService._internal();

    final FirebaseAuth _auth = FirebaseAuth.instance;
    final FirebaseFirestore _firestore = FirebaseFirestore.instance;

    // ============================================================
    // CURRENT USER
    // ============================================================

    User? get currentUser => _auth.currentUser;

    // ============================================================
    // AUTH STATE
    // ============================================================

    Stream<User?> get authStateChanges => _auth.authStateChanges();

    // ============================================================
    // SIGN UP
    // ============================================================

    Future<UserCredential> signUp({
      required String name,
      required String email,
      required String password,
    }) async {
      try {
        // 1. Create Firebase Authentication account
        final UserCredential credential = await _auth
            .createUserWithEmailAndPassword(
              email: email.trim(),
              password: password,
            );

        final User? user = credential.user;

        if (user == null) {
          throw FirebaseAuthException(
            code: 'user-creation-failed',
            message: 'Unable to create user.',
          );
        }

        // 2. Save display name in Firebase Authentication
        final String trimmedName = name.trim();

        if (trimmedName.isNotEmpty) {
          await user.updateDisplayName(trimmedName);
        }

        // 3. Create the user's Firestore document
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'name': trimmedName,
          'email': email.trim(),
          'createdAt': FieldValue.serverTimestamp(),

          // Default profile statistics
          'workouts': 0,
          'totalKm': 0,
          'streak': 0,
        });

        return credential;
      } on FirebaseAuthException {
        rethrow;
      } on FirebaseException {
        rethrow;
      }
    }

    // ============================================================
    // GET USER PROFILE
    // ============================================================

    Future<DocumentSnapshot<Map<String, dynamic>>> getUserProfile() async {
      final User? user = _auth.currentUser;

      if (user == null) {
        throw FirebaseAuthException(
          code: 'no-current-user',
          message: 'No authenticated user found.',
        );
      }

      return await _firestore.collection('users').doc(user.uid).get();
    }

    // ============================================================
    // SIGN IN
    // ============================================================

    Future<UserCredential> signIn({
      required String email,
      required String password,
    }) async {
      try {
        return await _auth.signInWithEmailAndPassword(
          email: email.trim(),
          password: password,
        );
      } on FirebaseAuthException {
        rethrow;
      }
    }

    // ============================================================
    // PASSWORD RESET
    // ============================================================

    Future<void> sendPasswordResetEmail({required String email}) async {
      try {
        await _auth.sendPasswordResetEmail(email: email.trim());
      } on FirebaseAuthException {
        rethrow;
      }
    }

    // ============================================================
    // LOGOUT
    // ============================================================

    Future<void> signOut() async {
      await _auth.signOut();
    }

    // ============================================================
    // EMAIL VERIFICATION
    // ============================================================

    Future<void> sendEmailVerification() async {
      final User? user = _auth.currentUser;

      if (user == null) {
        throw FirebaseAuthException(
          code: 'no-current-user',
          message: 'No authenticated user found.',
        );
      }

      if (!user.emailVerified) {
        await user.sendEmailVerification();
      }
    }

    // ============================================================
    // RELOAD USER
    // ============================================================

    Future<void> reloadUser() async {
      await _auth.currentUser?.reload();
    }
  }
