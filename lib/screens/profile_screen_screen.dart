import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ember_fitness/services/auth_service.dart';
import 'package:ember_fitness/widgets/common/logout_button.dart';
import 'package:ember_fitness/widgets/common/settings_tile.dart';
import 'package:ember_fitness/widgets/common/profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:ember_fitness/screens/health_data_screen.dart';
import 'package:ember_fitness/screens/notifications_screen.dart';
import 'package:ember_fitness/screens/privacy_security_screen.dart';
import 'package:ember_fitness/screens/help_center_screen.dart';
import 'package:ember_fitness/screens/rate_app_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileScreen extends StatefulWidget {
  final String title;

  const ProfileScreen({
    super.key,
    required this.title,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _name = 'Loading...';
  String _email = '';
  String _joinedDate = '';

  int _workouts = 0;
  double _totalKm = 0;
  int _streak = 0;

  final User? user = FirebaseAuth.instance.currentUser;

  bool _isLoadingProfile = true;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  // ============================================================
  // LOAD USER PROFILE
  // ============================================================

  Future<void> _loadUserProfile() async {
    try {
      final userProfile =
          await AuthService.instance.getUserProfile();

      if (!mounted) return;

      final data = userProfile.data();

      // ----------------------------------------------------------
      // NO FIRESTORE PROFILE
      // ----------------------------------------------------------

      if (data == null) {
        setState(() {
          _name = user?.displayName ?? 'User';
          _email = AuthService.instance.currentUser?.email ?? '';
          _joinedDate = '';

          _workouts = 0;
          _totalKm = 0;
          _streak = 0;

          _isLoadingProfile = false;
        });

        return;
      }

      // ----------------------------------------------------------
      // BASIC PROFILE DATA
      // ----------------------------------------------------------

      final String name =
          data['name']?.toString().trim() ?? '';

      final String email =
          data['email']?.toString().trim() ??
              AuthService.instance.currentUser?.email ??
              '';

      // ----------------------------------------------------------
      // JOINED DATE
      // ----------------------------------------------------------

      final Timestamp? createdAt =
          data['createdAt'] as Timestamp?;

      String joinedDate = '';

      if (createdAt != null) {
        final DateTime date = createdAt.toDate();

        joinedDate =
            'Joined ${_monthName(date.month)} ${date.year}';
      }

      // ----------------------------------------------------------
      // STATISTICS
      // ----------------------------------------------------------

      final int workouts =
          (data['workouts'] as num?)?.toInt() ?? 0;

      final double totalKm =
          (data['totalKm'] as num?)?.toDouble() ?? 0;

      final int streak =
          (data['streak'] as num?)?.toInt() ?? 0;

      // ----------------------------------------------------------
      // UPDATE UI
      // ----------------------------------------------------------

      setState(() {
        _name = name.isEmpty ? 'User' : name;
        _email = email;
        _joinedDate = joinedDate;

        _workouts = workouts;
        _totalKm = totalKm;
        _streak = streak;

        _isLoadingProfile = false;
      });
    } catch (e) {
      if (!mounted) return;

      final User? currentUser =
          AuthService.instance.currentUser;

      setState(() {
        _name =
            currentUser?.displayName?.isNotEmpty == true
                ? currentUser!.displayName!
                : 'User';

        _email = currentUser?.email ?? '';
        _joinedDate = '';

        _workouts = 0;
        _totalKm = 0;
        _streak = 0;

        _isLoadingProfile = false;
      });
    }
  }

  // ============================================================
  // MONTH NAME
  // ============================================================

  String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return months[month - 1];
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double screenWidth = constraints.maxWidth;

          // --------------------------------------------------
          // RESPONSIVE BREAKPOINTS
          // --------------------------------------------------

          final bool isPhone = screenWidth < 600;

          final bool isTablet =
              screenWidth >= 600 && screenWidth < 1024;

          final double maxContentWidth = isPhone
              ? double.infinity
              : isTablet
                  ? 700
                  : 850;

          final double horizontalPadding = isPhone
              ? 15
              : isTablet
                  ? 24
                  : 30;

          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: maxContentWidth,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 15,
                  ),
                  child: Column(
                    children: [
                      // ==========================================
                      // PROFILE
                      // ==========================================

                      SizedBox(
                        height: isPhone ? 20 : 30,
                      ),

                      const ProfileAvatar(),

                      const SizedBox(height: 8),

                      Text(
                        _isLoadingProfile
                            ? 'Loading...'
                            : _name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      if (_email.isNotEmpty) ...[
                        const SizedBox(height: 3),

                        Text(
                          _email,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],

                      const SizedBox(height: 2),

                      Text(
                        _joinedDate,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w200,
                        ),
                      ),

                      SizedBox(
                        height: isPhone ? 35 : 45,
                      ),

                      // ==========================================
                      // STATISTICS
                      // ==========================================

                      _buildStatistics(
                        screenWidth: screenWidth,
                        isPhone: isPhone,
                      ),

                      const SizedBox(height: 25),

                      // ==========================================
                      // ACCOUNT SETTINGS
                      // ==========================================

                      _buildSectionTitle(
                        'ACCOUNT SETTINGS',
                      ),

                      const SizedBox(height: 10),

                      _buildAccountSettings(),

                      const SizedBox(height: 25),

                      // ==========================================
                      // SUPPORT
                      // ==========================================

                      _buildSectionTitle('SUPPORT'),

                      const SizedBox(height: 10),

                      _buildSupport(),

                      const SizedBox(height: 25),

                      // ==========================================
                      // LOGOUT
                      // ==========================================

                      const SizedBox(
                        width: double.infinity,
                        child: LogoutButton(),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ============================================================
  // STATISTICS
  // ============================================================

  Widget _buildStatistics({
    required double screenWidth,
    required bool isPhone,
  }) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            value: _workouts.toString(),
            label: 'WORKOUTS',
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _buildStatCard(
            value: _totalKm.toStringAsFixed(1),
            label: 'KM TOTAL',
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _buildStatCard(
            value: _streak.toString(),
            label: 'DAY STREAK',
          ),
        ),
      ],
    );
  }

  // ============================================================
  // STAT CARD
  // ============================================================

  Widget _buildStatCard({
    required String value,
    required String label,
  }) {
    return SizedBox(
      height: 70,
      child: Card(
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        color: Colors.grey[200],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 2),

            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w100,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.grey[600],
        ),
      ),
    );
  }

  // ============================================================
  // ACCOUNT SETTINGS
  // ============================================================

  Widget _buildAccountSettings() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          SettingsTile(
            icon: Icons.monitor_heart_outlined,
            iconColor: Colors.deepOrangeAccent,
            title: 'Health Data',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const HealthDataScreen(),
                ),
              );
            },
          ),

          const Divider(height: 1),

          SettingsTile(
            icon: Icons.notifications,
            iconColor: Colors.blue,
            title: 'Notifications',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const NotificationsScreen(),
                ),
              );
            },
          ),

          const Divider(height: 1),

          SettingsTile(
            icon: Icons.shield_outlined,
            iconColor: Colors.purple,
            title: 'Privacy & Security',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const PrivacySecurityScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SUPPORT
  // ============================================================

  Widget _buildSupport() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          SettingsTile(
            icon: Icons.help_outline,
            iconColor: Colors.green,
            title: 'Help Center',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const HelpCenterScreen(),
                ),
              );
            },
          ),

          const Divider(height: 1),

          SettingsTile(
            icon: Icons.star,
            iconColor:
                const Color.fromARGB(255, 239, 114, 35),
            title: 'Rate the App',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const RateAppScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}