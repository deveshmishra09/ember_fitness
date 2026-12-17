import 'package:ember_fitness/screens/activity_hub_screen.dart';
import 'package:ember_fitness/screens/insights_screen.dart';
import 'package:ember_fitness/screens/streak_screen.dart';
import 'package:flutter/material.dart';
import 'dart:ui';

class CustomFooter extends StatelessWidget {
  final int selectedIndex;

  const CustomFooter({
    super.key,
    required this.selectedIndex,
  });

  void _navigate(BuildContext context, int index) {
    if (index == selectedIndex) return;

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const StreakScreen(),
        ),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const ActivityHubScreen(
            title: 'Activity Hub',
          ),
        ),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const InsightsScreen(
            title: 'Insights',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(35),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 8,
              sigmaY: 8,
            ),
            child: Container(
              height: 70,

              // 🔥 TRANSPARENT / GLASS EFFECT
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.78),
                borderRadius: BorderRadius.circular(35),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.5),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 15,
                    spreadRadius: 1,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: Row(
                children: [
                  _buildItem(
                    context,
                    index: 0,
                    icon: Icons.local_fire_department,
                    label: 'STREAK',
                  ),

                  _buildItem(
                    context,
                    index: 1,
                    icon: Icons.directions_run,
                    label: 'ACTIVITY',
                  ),

                  _buildItem(
                    context,
                    index: 2,
                    icon: Icons.bar_chart,
                    label: 'INSIGHTS',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildItem(
    BuildContext context, {
    required int index,
    required IconData icon,
    required String label,
  }) {
    final bool isSelected = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _navigate(context, index),
        child: Container(
          height: 52,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            // 🔥 Selected item is also slightly transparent
            color: isSelected
                ? const Color(0xFFFFE9E3).withValues(alpha: 0.85)
                : const Color.fromARGB(0, 217, 13, 13),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 20,
                color: isSelected
                    ? const Color(0xFFFF7043)
                    : Colors.grey.shade600,
              ),

              const SizedBox(height: 2),

              Text(
                label,
                style: TextStyle(
                  color: isSelected
                      ? const Color(0xFFFF7043)
                      : Colors.grey.shade600,
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}