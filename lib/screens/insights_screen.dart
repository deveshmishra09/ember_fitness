import 'package:ember_fitness/models/activity_data.dart';
import 'package:ember_fitness/widgets/common/activity_card.dart';
import 'package:ember_fitness/widgets/activity_hub/activity_chart.dart';
import 'package:ember_fitness/widgets/activity_hub/cute_heart.dart';
import 'package:ember_fitness/widgets/common/build_appbar.dart';
import 'package:ember_fitness/widgets/common/custom_footer.dart';
import 'package:flutter/material.dart' hide ActionDispatcher;

class InsightsScreen extends StatefulWidget {
  final String title;

  const InsightsScreen({
    super.key,
    required this.title,
  });

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  final List<ActivityData> weeklyData = [
    ActivityData(day: 'M', value: 50),
    ActivityData(day: 'T', value: 55),
    ActivityData(day: 'W', value: 25),
    ActivityData(
      day: 'T',
      value: 100,
      isSelected: true,
    ),
    ActivityData(day: 'F', value: 45),
    ActivityData(day: 'S', value: 60),
    ActivityData(day: 'S', value: 30),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: BuildAppBar(
          title: 'Insights',
          subtitle: 'Your fitness trends',
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          final bool isPhone = width < 600;
          final bool isTablet = width >= 600 && width < 1024;

          double maxContentWidth;

          if (isPhone) {
            maxContentWidth = double.infinity;
          } else if (isTablet) {
            maxContentWidth = 750;
          } else {
            maxContentWidth = 900;
          }

          double horizontalPadding;

          if (isPhone) {
            horizontalPadding = 15;
          } else if (isTablet) {
            horizontalPadding = 24;
          } else {
            horizontalPadding = 32;
          }

          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: maxContentWidth,
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    10,
                    horizontalPadding,
                    30,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 10),

_buildConsistencyCard(
  isPhone: isPhone,
),

const SizedBox(height: 20),

_buildSectionTitle(
  'Activity Grid',
  'This Week',
),

const SizedBox(height: 8),

Card(
  elevation: 0,
  color: Colors.grey[200],
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(25),
  ),
  child: Padding(
    padding: const EdgeInsets.all(8),
    child: ActivityChart(
      data: weeklyData,
      selectedIndex: 3,
    ),
  ),
),
                      const SizedBox(height: 15),

                      // -------------------------
                      // Readiness + Consistency
                      // -------------------------

                      _buildInsightCards(
                        isPhone: isPhone,
                      ),

                      const SizedBox(height: 20),

                      // -------------------------
                      // Activity Breakdown
                      // -------------------------

                      _buildSectionTitle(
                        'Activity Breakdown',
                        null,
                      ),

                      const SizedBox(height: 10),

                      _buildActivityBreakdown(),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: const CustomFooter(
        selectedIndex: 2,
      ),
    );
  }

  // ============================================================
  // CONSISTENCY CARD
  // ============================================================

  Widget _buildConsistencyCard({
    required bool isPhone,
  }) {
    return Card(
      elevation: 0,
      color: const Color.fromARGB(
        255,
        248,
        232,
        226,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(
        padding: EdgeInsets.all(
          isPhone ? 16 : 22,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Heart
            Container(
              width: isPhone ? 70 : 85,
              height: isPhone ? 70 : 85,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Center(
                child: CuteHeart(
                  size: isPhone ? 55 : 65,
                ),
              ),
            ),

            SizedBox(
              width: isPhone ? 15 : 25,
            ),

            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Consistency is key!',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    'You\'ve hit your goal 5 days this week. '
                    'Your average intensity is up 8% compared '
                    'to last month. Keep it up!',
                    style: const TextStyle(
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

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget _buildSectionTitle(
    String title,
    String? trailing,
  ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),

        if (trailing != null)
          Text(
            trailing,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
      ],
    );
  }

  // ============================================================
  // INSIGHT CARDS
  // ============================================================

  Widget _buildInsightCards({
    required bool isPhone,
  }) {
    final cards = [
      ActivityCard(
        activityIcon: Icons.battery_charging_full_sharp,
        iconColor: Colors.green,
        value: '82%',
        unit: 'Ready for high intensity',
        space1: 20,
        space2: 5,
      ),

      ActivityCard(
        activityIcon: Icons.star,
        iconColor: const Color.fromARGB(
          255,
          220,
          82,
          8,
        ),
        value: '4.8',
        unit: 'Scale of 1-5 this week',
        space1: 30,
        space2: 0,
      ),
    ];

    // Phone:
    // 2 cards side by side
    //
    // Tablet/Desktop:
    // Also side by side, but they expand
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: isPhone ? 160 : 170,
            child: cards[0],
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: SizedBox(
            height: isPhone ? 160 : 170,
            child: cards[1],
          ),
        ),
      ],
    );
  }

  // ============================================================
  // ACTIVITY BREAKDOWN
  // ============================================================

  Widget _buildActivityBreakdown() {
    return Card(
      elevation: 0,
      color: Colors.grey[200],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
        child: Column(
          children: [
            _buildActivityRow(
              icon: Icons.directions_walk,
              title: 'Walking',
              percentage: '40% OF TOTAL',
              duration: '6.2 hrs',
            ),

            const SizedBox(height: 20),
            const SizedBox(width: 15),

            _buildActivityRow(
              icon: Icons.pool,
              title: 'Swimming',
              percentage: '30% OF TOTAL',
              duration: '4.1 hrs',
            ),

            const SizedBox(height: 20),

            _buildActivityRow(
              icon: Icons.hiking,
              title: 'Climbing',
              percentage: '20% OF TOTAL',
              duration: '3.4 hrs',
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // SINGLE ACTIVITY ROW
  // ============================================================

  Widget _buildActivityRow({
    required IconData icon,
    required String title,
    required String percentage,
    required String duration,
  }) {
    return Row(
      children: [
        // Icon
        SizedBox(
          width: 45,
          child: Icon(
            icon,
            color: Colors.black,
            size: 30,
          ),
        ),

        // Title + percentage
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                percentage,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),

        // Duration
        Text(
          duration,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}