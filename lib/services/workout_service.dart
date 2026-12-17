import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class WorkoutService {
  WorkoutService._internal();

  static final WorkoutService instance = WorkoutService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ============================================================
  // CURRENT USER
  // ============================================================

  User? get currentUser => _auth.currentUser;

  // ============================================================
  // SAVE COMPLETED WORKOUT
  // ============================================================

  Future<void> saveWorkout({
    required double distanceKm,
    required Duration duration,
    int calories = 0,
    int steps = 0,
    double elevationGain = 0,
    DateTime? completedAt,
  }) async {
    final User? user = _auth.currentUser;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'No authenticated user found.',
      );
    }

    if (distanceKm < 0) {
      throw ArgumentError(
        'Distance cannot be negative.',
      );
    }

    if (calories < 0) {
      throw ArgumentError(
        'Calories cannot be negative.',
      );
    }

    if (steps < 0) {
      throw ArgumentError(
        'Steps cannot be negative.',
      );
    }

    if (elevationGain < 0) {
      throw ArgumentError(
        'Elevation gain cannot be negative.',
      );
    }

    final DateTime workoutDate =
        completedAt ?? DateTime.now();

    final DocumentReference<Map<String, dynamic>> userRef =
        _firestore.collection('users').doc(user.uid);

    final CollectionReference<Map<String, dynamic>> workoutsRef =
        userRef.collection('workouts');

    final DocumentReference<Map<String, dynamic>> workoutRef =
        workoutsRef.doc();

    await _firestore.runTransaction((transaction) async {
      // ----------------------------------------------------------
      // GET USER PROFILE
      // ----------------------------------------------------------

      final DocumentSnapshot<Map<String, dynamic>> userSnapshot =
          await transaction.get(userRef);

      final Map<String, dynamic> userData =
          userSnapshot.data() ?? {};

      // ----------------------------------------------------------
      // CURRENT STATISTICS
      // ----------------------------------------------------------

      final int currentWorkouts =
          (userData['workouts'] as num?)?.toInt() ?? 0;

      final double currentTotalKm =
          (userData['totalKm'] as num?)?.toDouble() ?? 0;

      // ----------------------------------------------------------
      // NEW STATISTICS
      // ----------------------------------------------------------

      final int newWorkouts =
          currentWorkouts + 1;

      final double newTotalKm =
          currentTotalKm + distanceKm;

      // ----------------------------------------------------------
      // SAVE WORKOUT
      // ----------------------------------------------------------

      transaction.set(
        workoutRef,
        {
          'distanceKm': distanceKm,
          'durationSeconds': duration.inSeconds,
          'calories': calories,
          'steps': steps,
          'elevationGain': elevationGain,
          'completedAt': Timestamp.fromDate(workoutDate),
        },
      );

      // ----------------------------------------------------------
      // UPDATE USER STATISTICS
      // ----------------------------------------------------------

      transaction.set(
        userRef,
        {
          'workouts': newWorkouts,
          'totalKm': newTotalKm,
        },
        SetOptions(merge: true),
      );
    });

    // ------------------------------------------------------------
    // UPDATE STREAK
    // ------------------------------------------------------------

    await _updateStreak();
  }

  // ============================================================
  // UPDATE STREAK
  // ============================================================

  Future<void> _updateStreak() async {
    final User? user = _auth.currentUser;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'No authenticated user found.',
      );
    }

    final DocumentReference<Map<String, dynamic>> userRef =
        _firestore.collection('users').doc(user.uid);

    final CollectionReference<Map<String, dynamic>> workoutsRef =
        userRef.collection('workouts');

    final QuerySnapshot<Map<String, dynamic>> snapshot =
        await workoutsRef
            .orderBy('completedAt', descending: false)
            .get();

    if (snapshot.docs.isEmpty) {
      await userRef.set(
        {
          'streak': 0,
        },
        SetOptions(merge: true),
      );

      return;
    }

    // ----------------------------------------------------------
    // COLLECT UNIQUE WORKOUT DAYS
    // ----------------------------------------------------------

    final Set<DateTime> workoutDays = {};

    for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
        in snapshot.docs) {
      final Map<String, dynamic> data = doc.data();

      final Timestamp? timestamp =
          data['completedAt'] as Timestamp?;

      if (timestamp == null) {
        continue;
      }

      final DateTime date =
          timestamp.toDate();

      workoutDays.add(
        DateTime(
          date.year,
          date.month,
          date.day,
        ),
      );
    }

    if (workoutDays.isEmpty) {
      await userRef.set(
        {
          'streak': 0,
        },
        SetOptions(merge: true),
      );

      return;
    }

    // ----------------------------------------------------------
    // SORT DAYS
    // ----------------------------------------------------------

    final List<DateTime> sortedDays =
        workoutDays.toList()
          ..sort();

    // ----------------------------------------------------------
    // CALCULATE CURRENT STREAK
    // ----------------------------------------------------------

    final DateTime today = _dateOnly(
      DateTime.now(),
    );

    final DateTime latestWorkout =
        sortedDays.last;

    final int daysSinceLatestWorkout =
        today.difference(latestWorkout).inDays;

    // If the most recent workout was more than
    // one day ago, the current streak is broken.
    if (daysSinceLatestWorkout > 1) {
      await userRef.set(
        {
          'streak': 0,
        },
        SetOptions(merge: true),
      );

      return;
    }

    int streak = 1;

    for (int i = sortedDays.length - 1;
        i > 0;
        i--) {
      final int difference =
          sortedDays[i]
              .difference(sortedDays[i - 1])
              .inDays;

      if (difference == 1) {
        streak++;
      } else {
        break;
      }
    }

    await userRef.set(
      {
        'streak': streak,
      },
      SetOptions(merge: true),
    );
  }

  // ============================================================
  // GET USER STATISTICS
  // ============================================================

  Future<Map<String, dynamic>> getStatistics() async {
    final User? user = _auth.currentUser;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'No authenticated user found.',
      );
    }

    final DocumentSnapshot<Map<String, dynamic>> snapshot =
        await _firestore
            .collection('users')
            .doc(user.uid)
            .get();

    final Map<String, dynamic> data =
        snapshot.data() ?? {};

    return {
      'workouts':
          (data['workouts'] as num?)?.toInt() ?? 0,
      'totalKm':
          (data['totalKm'] as num?)?.toDouble() ?? 0,
      'streak':
          (data['streak'] as num?)?.toInt() ?? 0,
    };
  }

  // ============================================================
  // GET WORKOUT HISTORY
  // ============================================================

  Stream<QuerySnapshot<Map<String, dynamic>>>
      getWorkoutHistory() {
    final User? user = _auth.currentUser;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'No authenticated user found.',
      );
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('workouts')
        .orderBy(
          'completedAt',
          descending: true,
        )
        .snapshots();
  }

  // ============================================================
  // DATE ONLY
  // ============================================================

  DateTime _dateOnly(DateTime date) {
    return DateTime(
      date.year,
      date.month,
      date.day,
    );
  }
}

