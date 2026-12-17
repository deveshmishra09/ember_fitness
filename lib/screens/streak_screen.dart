import 'package:ember_fitness/widgets/common/activity_card.dart';
import 'package:ember_fitness/widgets/common/build_appbar.dart';
import 'package:ember_fitness/widgets/common/custom_footer.dart';
import 'package:ember_fitness/widgets/activity_hub/shared_calander.dart';
import 'package:flutter/material.dart';

class StreakScreen extends StatefulWidget {
  const StreakScreen({super.key});
  
  @override
  State<StreakScreen> createState() => _StreakScreenState();
}

class _StreakScreenState extends State<StreakScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: BuildAppBar(
          title: 'Your Momentum',
          subtitle: 'Keep it going, Reweb!',
        ),
      ),

      // =====================================================
      // BODY
      // =====================================================

      body: LayoutBuilder(
        builder: (context, constraints) {
          final double screenWidth = constraints.maxWidth;

          // ------------------------------------------
          // BREAKPOINTS
          // ------------------------------------------

          final bool isPhone = screenWidth < 600;
          final bool isTablet =
              screenWidth >= 600 && screenWidth < 1024;

          final double horizontalPadding = isPhone
              ? 15
              : isTablet
                  ? 24
                  : 30;

          // Keep content from becoming excessively wide
          // on desktop/web.
          final double maxContentWidth = isPhone
              ? double.infinity
              : isTablet
                  ? 700
                  : 850;

          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: maxContentWidth,
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    15,
                    horizontalPadding,
                    50,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ==================================================
                      // STREAK CARD
                      // ==================================================

                      _buildStreakCard(
                        isPhone: isPhone,
                      ),

                      const SizedBox(height: 20),

                      // ==================================================
                      // ACTIVITY GRID TITLE
                      // ==================================================

                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Activity Grid',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),

                          Text(
                            'Last 5 Weeks',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // ==================================================
                      // CALENDAR
                      // ==================================================

                      _buildCalendar(),

                      const SizedBox(height: 15),

                      // ==================================================
                      // ACTIVITY CARDS
                      // ==================================================

                      _buildActivityCards(
                        isPhone: isPhone,
                      ),

                      const SizedBox(height: 10),

                      // ==================================================
                      // CONSISTENCY RATING
                      // ==================================================

                      _buildConsistencyCard(
                        isPhone: isPhone,
                      ),

                      const SizedBox(height: 15),

                      // ==================================================
                      // HEALTHY BALANCE
                      // ==================================================

                      _buildHealthyBalanceCard(
                        isPhone: isPhone,
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: const CustomFooter(
        selectedIndex: 0,
      ),
    );
  }

  // ============================================================
  // STREAK CARD
  // ============================================================

  Widget _buildStreakCard({
    required bool isPhone,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 25,
          horizontal: 15,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '24',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: isPhone ? 90 : 110,
              ),
            ),

            const Text(
              'Data Streak',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 10),

            // Personal best badge
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: const Color.fromARGB(
                  255,
                  254,
                  227,
                  227,
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.star,
                    color: Color.fromARGB(
                      255,
                      239,
                      104,
                      51,
                    ),
                    size: 20,
                  ),

                  SizedBox(width: 5),

                  Text(
                    'New Personal Best!',
                    style: TextStyle(
                      color: Color.fromARGB(
                        255,
                        241,
                        104,
                        50,
                      ),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // CALENDAR
  // ============================================================

  Widget _buildCalendar() {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      color: Colors.grey[200],
      child: const Padding(
        padding: EdgeInsets.all(12),
        child: SharedCalendar(),
      ),
    );
  }

  // ============================================================
  // ACTIVITY CARDS
  // ============================================================

  Widget _buildActivityCards({
    required bool isPhone,
  }) {
    return Row(
      children: [
        Expanded(
          child: ActivityCard(
            activityIcon: Icons.calendar_month,
            iconColor: const Color.fromARGB(
              255,
              220,
              82,
              8,
            ),
            value: '6/7',
            unit: 'Days active this\nweek',
            space1: 20,
            space2: 5,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: ActivityCard(
            activityIcon: Icons.workspace_premium,
            iconColor: const Color.fromARGB(
              255,
              220,
              195,
              8,
            ),
            value: '32',
            unit: 'Best streak (Dec)',
            space1: 30,
            space2: 0,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // CONSISTENCY CARD
  // ============================================================

  Widget _buildConsistencyCard({
    required bool isPhone,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      color: const Color.fromARGB(
        255,
        237,
        123,
        66,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          15,
          20,
          15,
          25,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Row(
              children: [
                const Icon(
                  Icons.event_available_outlined,
                  size: 15,
                  color: Colors.white,
                ),

                const SizedBox(width: 8),

                const Expanded(
                  child: Text(
                    'Consistency Rating',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 5),

            // Rating
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  'A+',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isPhone ? 45 : 50,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(width: 8),

                const Text(
                  'Elite',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 5),

            // Description
            const Text(
              "You've maintained your streak despite "
              "a busy week. That's true mental "
              "toughness.",
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // HEALTHY BALANCE
  // ============================================================

  Widget _buildHealthyBalanceCard({
    required bool isPhone,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      color: Colors.grey[200],
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ------------------------------------------
            // ICON
            // ------------------------------------------

            Container(
              width: isPhone ? 65 : 80,
              height: isPhone ? 65 : 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Icon(
                Icons.local_cafe,
                size: isPhone ? 28 : 30,
                color: Colors.blue[900],
              ),
            ),

            const SizedBox(width: 20),

            // ------------------------------------------
            // TEXT
            // ------------------------------------------

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Healthy Balance',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    'You took 4 recovery days this '
                    'month. Your performance metrics '
                    'improved by 8% after rest.',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}