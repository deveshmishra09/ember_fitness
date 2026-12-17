import 'package:flutter/material.dart';

class HealthDataScreen extends StatefulWidget {
  const HealthDataScreen({super.key});

  @override
  State<HealthDataScreen> createState() => _HealthDataScreenState();
}

class _HealthDataScreenState extends State<HealthDataScreen> {
  bool healthAccess = true;
  bool steps = true;
  bool distance = true;
  bool calories = true;
  bool heartRate = false;

  static const Color emberOrange = Color(0xFFFF7A45);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Health Data'), centerTitle: true),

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

                      _buildSectionTitle('HEALTH ACCESS'),

                      const SizedBox(height: 10),

                      _buildSettingsContainer(
                        children: [
                          _buildSwitchTile(
                            icon: Icons.monitor_heart_outlined,
                            iconColor: Colors.deepOrangeAccent,
                            title: 'Health Data Access',
                            subtitle:
                                'Allow Ember Fitness to access your health data',
                            value: healthAccess,
                            onChanged: (value) {
                              setState(() {
                                healthAccess = value;
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      _buildSectionTitle('ACTIVITY DATA'),

                      const SizedBox(height: 10),

                      _buildSettingsContainer(
                        children: [
                          _buildSwitchTile(
                            icon: Icons.directions_walk,
                            iconColor: Colors.green,
                            title: 'Steps',
                            subtitle: 'Track your daily steps',
                            value: steps,
                            onChanged: (value) {
                              setState(() {
                                steps = value;
                              });
                            },
                          ),

                          _divider(),

                          _buildSwitchTile(
                            icon: Icons.location_on_outlined,
                            iconColor: Colors.blue,
                            title: 'Distance',
                            subtitle: 'Track distance during activities',
                            value: distance,
                            onChanged: (value) {
                              setState(() {
                                distance = value;
                              });
                            },
                          ),

                          _divider(),

                          _buildSwitchTile(
                            icon: Icons.local_fire_department_outlined,
                            iconColor: Colors.red,
                            title: 'Calories',
                            subtitle: 'Track calories burned',
                            value: calories,
                            onChanged: (value) {
                              setState(() {
                                calories = value;
                              });
                            },
                          ),

                          _divider(),

                          _buildSwitchTile(
                            icon: Icons.favorite_outline,
                            iconColor: Colors.pink,
                            title: 'Heart Rate',
                            subtitle: 'Track heart rate during workouts',
                            value: heartRate,
                            onChanged: (value) {
                              setState(() {
                                heartRate = value;
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Text(
                        'Health data is used to provide accurate activity '
                        'statistics and personalized fitness insights.',
                        style: TextStyle(fontSize: 11, color: Colors.grey[600]),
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
        _buildIconContainer(
          Icons.monitor_heart_outlined,
          Colors.deepOrangeAccent,
        ),

        const SizedBox(width: 15),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Health Data',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 3),
              Text(
                'Manage your fitness and health information',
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

  Widget _buildSettingsContainer({required List<Widget> children}) {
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
          _buildIconContainer(icon, iconColor),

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
            activeThumbColor: emberOrange,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildIconContainer(IconData icon, Color color) {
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
