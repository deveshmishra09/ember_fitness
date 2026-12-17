import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool notifications = true;
  bool workoutReminders = true;
  bool progressUpdates = true;
  bool weeklySummary = true;
  bool achievements = false;

  static const Color notificationBlue = Color(0xFF3478F6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications'), centerTitle: true),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          final bool isPhone = width < 600;

          final double maxWidth = isPhone
              ? double.infinity
              : width < 1024
              ? 700
              : 850;

          final double horizontalPadding = isPhone ? 15 : 25;

          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    20,
                    horizontalPadding,
                    30,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(),

                      const SizedBox(height: 25),

                      _buildSectionTitle('GENERAL'),

                      const SizedBox(height: 10),

                      _buildContainer(
                        children: [
                          _buildSwitchTile(
                            icon: Icons.notifications_outlined,
                            iconColor: notificationBlue,
                            title: 'Notifications',
                            subtitle:
                                'Receive notifications from Ember Fitness',
                            value: notifications,
                            onChanged: (value) {
                              setState(() {
                                notifications = value;
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      _buildSectionTitle('FITNESS'),

                      const SizedBox(height: 10),

                      _buildContainer(
                        children: [
                          _buildSwitchTile(
                            icon: Icons.alarm_outlined,
                            iconColor: Colors.orange,
                            title: 'Workout Reminders',
                            subtitle:
                                'Get reminded when it is time to work out',
                            value: workoutReminders,
                            onChanged: (value) {
                              setState(() {
                                workoutReminders = value;
                              });
                            },
                          ),

                          _divider(),

                          _buildSwitchTile(
                            icon: Icons.trending_up,
                            iconColor: Colors.green,
                            title: 'Progress Updates',
                            subtitle: 'Receive updates about your progress',
                            value: progressUpdates,
                            onChanged: (value) {
                              setState(() {
                                progressUpdates = value;
                              });
                            },
                          ),

                          _divider(),

                          _buildSwitchTile(
                            icon: Icons.calendar_month_outlined,
                            iconColor: Colors.purple,
                            title: 'Weekly Summary',
                            subtitle: 'Receive your weekly fitness summary',
                            value: weeklySummary,
                            onChanged: (value) {
                              setState(() {
                                weeklySummary = value;
                              });
                            },
                          ),

                          _divider(),

                          _buildSwitchTile(
                            icon: Icons.emoji_events_outlined,
                            iconColor: Colors.amber,
                            title: 'Achievements',
                            subtitle: 'Get notified when you reach milestones',
                            value: achievements,
                            onChanged: (value) {
                              setState(() {
                                achievements = value;
                              });
                            },
                          ),
                        ],
                      ),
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

  Widget _buildHeader() {
    return Row(
      children: [
        _icon(Icons.notifications_outlined, notificationBlue),

        const SizedBox(width: 15),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Notifications',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 3),
              Text(
                'Choose what you want to be notified about',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: Colors.grey[600],
      ),
    );
  }

  Widget _buildContainer({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      child: Row(
        children: [
          _icon(icon, iconColor),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          Switch(
            value: value,
            activeThumbColor: notificationBlue,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _icon(IconData icon, Color color) {
    return Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _divider() {
    return const Divider(height: 1, indent: 65, endIndent: 15);
  }
}
