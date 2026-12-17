import 'package:ember_fitness/models/activity_data.dart';
import 'package:ember_fitness/widgets/common/activity_card.dart';
import 'package:ember_fitness/widgets/activity_hub/activity_chart.dart';
import 'package:ember_fitness/widgets/common/build_appbar.dart';
import 'package:ember_fitness/widgets/common/custom_footer.dart';
import 'package:ember_fitness/widgets/common/duration_card.dart';
import 'package:ember_fitness/widgets/common/duration_tab.dart';
import 'package:flutter/material.dart';

class ActivityHubScreen extends StatefulWidget {
  const ActivityHubScreen({
    super.key,
    required this.title,
  });

  final String title;

  @override
  State<ActivityHubScreen> createState() =>
      _ActivityHubScreenState();
}

class _ActivityHubScreenState
    extends State<ActivityHubScreen> {

  // =========================================================
  // CURRENT SELECTION
  // =========================================================

  ActionType selectedAction =
      ActionType.week;

  // =========================================================
  // WEEK DATA
  // =========================================================

  final List<ActivityData> weeklyData = [
    ActivityData(
      day: 'M',
      value: 50,
    ),
    ActivityData(
      day: 'T',
      value: 55,
    ),
    ActivityData(
      day: 'W',
      value: 25,
    ),
    ActivityData(
      day: 'T',
      value: 80,
      isSelected: true,
    ),
    ActivityData(
      day: 'F',
      value: 45,
    ),
    ActivityData(
      day: 'S',
      value: 60,
    ),
    ActivityData(
      day: 'S',
      value: 30,
    ),
  ];

  // =========================================================
  // MONTH DATA
  // =========================================================

  final List<ActivityData> monthlyData = [
    ActivityData(day: '1', value: 30),
    ActivityData(day: '2', value: 45),
    ActivityData(day: '3', value: 20),
    ActivityData(day: '4', value: 65),
    ActivityData(day: '5', value: 40),
    ActivityData(day: '6', value: 70),
    ActivityData(day: '7', value: 55),
    ActivityData(day: '8', value: 35),
    ActivityData(day: '9', value: 80),
    ActivityData(day: '10', value: 45),
    ActivityData(day: '11', value: 60),
    ActivityData(day: '12', value: 30),
    ActivityData(day: '13', value: 75),
    ActivityData(day: '14', value: 50),
    ActivityData(day: '15', value: 85),
    ActivityData(day: '16', value: 40),
    ActivityData(day: '17', value: 55),
    ActivityData(day: '18', value: 65),
    ActivityData(day: '19', value: 35),
    ActivityData(day: '20', value: 70),
    ActivityData(day: '21', value: 45),
    ActivityData(day: '22', value: 90),
    ActivityData(day: '23', value: 60),
    ActivityData(day: '24', value: 50),
    ActivityData(day: '25', value: 75),
    ActivityData(day: '26', value: 40),
    ActivityData(day: '27', value: 65),
    ActivityData(day: '28', value: 55),
    ActivityData(day: '29', value: 70),
    ActivityData(day: '30', value: 45),
    ActivityData(day: '31', value: 80),
  ];

  // =========================================================
  // YEAR DATA
  // =========================================================

  final List<ActivityData> yearlyData = [
    ActivityData(
      day: 'Jan',
      value: 45,
    ),
    ActivityData(
      day: 'Feb',
      value: 60,
    ),
    ActivityData(
      day: 'Mar',
      value: 52,
    ),
    ActivityData(
      day: 'Apr',
      value: 70,
    ),
    ActivityData(
      day: 'May',
      value: 65,
    ),
    ActivityData(
      day: 'Jun',
      value: 80,
    ),
    ActivityData(
      day: 'Jul',
      value: 72,
    ),
    ActivityData(
      day: 'Aug',
      value: 90,
      isSelected: true,
    ),
    ActivityData(
      day: 'Sep',
      value: 68,
    ),
    ActivityData(
      day: 'Oct',
      value: 75,
    ),
    ActivityData(
      day: 'Nov',
      value: 82,
    ),
    ActivityData(
      day: 'Dec',
      value: 88,
    ),
  ];

  // =========================================================
  // ALL / AVERAGE DATA
  // =========================================================

  final List<ActivityData> allData = [
    ActivityData(
      day: 'Jan',
      value: 52,
    ),
    ActivityData(
      day: 'Feb',
      value: 58,
    ),
    ActivityData(
      day: 'Mar',
      value: 61,
    ),
    ActivityData(
      day: 'Apr',
      value: 55,
    ),
    ActivityData(
      day: 'May',
      value: 67,
    ),
    ActivityData(
      day: 'Jun',
      value: 72,
    ),
    ActivityData(
      day: 'Jul',
      value: 64,
    ),
    ActivityData(
      day: 'Aug',
      value: 78,
    ),
    ActivityData(
      day: 'Sep',
      value: 70,
    ),
    ActivityData(
      day: 'Oct',
      value: 74,
    ),
    ActivityData(
      day: 'Nov',
      value: 69,
    ),
    ActivityData(
      day: 'Dec',
      value: 76,
    ),
  ];

  // =========================================================
  // GET CURRENT CHART DATA
  // =========================================================

  List<ActivityData> get currentChartData {
    switch (selectedAction) {
      case ActionType.week:
        return weeklyData;

      case ActionType.month:
        return monthlyData;

      case ActionType.year:
        return yearlyData;

      case ActionType.all:
        return allData;
    }
  }

  // =========================================================
  // GET SELECTED INDEX
  // =========================================================

  int get currentSelectedIndex {
    switch (selectedAction) {
      case ActionType.week:
        return 3;

      case ActionType.month:
        // Example: currently selected day
        // Change this according to your actual date.
        return 21;

      case ActionType.year:
        // August
        return 7;

      case ActionType.all:
        // Highest average value
        return _highestValueIndex(allData);
    }
  }

  // =========================================================
  // FIND HIGHEST VALUE
  // =========================================================

  int _highestValueIndex(
    List<ActivityData> data,
  ) {
    if (data.isEmpty) {
      return 0;
    }

    int index = 0;

    for (int i = 1; i < data.length; i++) {
      if (data[i].value > data[index].value) {
        index = i;
      }
    }

    return index;
  }

  // =========================================================
  // HANDLE TAB CHANGE
  // =========================================================

  void _changeAction(ActionType type) {
    setState(() {
      selectedAction = type;
    });
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: BuildAppBar(
          title: 'Activity Hub',
          subtitle: 'Thursday, Aug 26',
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          final bool isPhone = width < 600;

          final bool isTablet =
              width >= 600 && width < 1024;

          final bool isDesktop =
              width >= 1024;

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
                    crossAxisAlignment:
                        CrossAxisAlignment.stretch,
                    children: [
                      // =================================================
                      // DURATION TABS
                      // =================================================

                      DurationTab(
                        selectedType: selectedAction,
                        onChanged: _changeAction,
                      ),

                      const SizedBox(height: 10),

                      // =================================================
                      // CHART
                      // =================================================

                      ActivityChart(
                        data: currentChartData,
                        selectedIndex:
                            currentSelectedIndex,
                      ),

                      const SizedBox(height: 20),

                      // =================================================
                      // DURATION CARD
                      // =================================================

                      SizedBox(
                        width: double.infinity,
                        child: DurationCard(
                          durationIcon:
                              Icons.access_time_filled_outlined,
                          title: 'Duration',
                          duration: '2:45',
                          hour: 'hrs',
                          descriptionIcon:
                              Icons.trending_up_outlined,
                          description:
                              '+12% vs last week',
                        ),
                      ),

                      const SizedBox(height: 15),

                      // =================================================
                      // ACTIVITY CARDS
                      // =================================================

                      _buildActivityCards(
                        isPhone: isPhone,
                        isTablet: isTablet,
                        isDesktop: isDesktop,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: const CustomFooter(
        selectedIndex: 1,
      ),
    );
  }

  // ============================================================
  // ACTIVITY CARDS
  // ============================================================

  Widget _buildActivityCards({
    required bool isPhone,
    required bool isTablet,
    required bool isDesktop,
  }) {
    if (isTablet || isDesktop) {
      return Row(
        children: [
          Expanded(
            child: _activityCard(
              icon: Icons.local_fire_department,
              color: Colors.red,
              value: '842',
              unit: 'Active Kcal',
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: _activityCard(
              icon: Icons.location_on,
              color: Colors.blue,
              value: '8.5',
              unit: 'Kilometers',
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: _activityCard(
              icon: Icons.terrain,
              color: Colors.green,
              value: '124',
              unit: 'Meters Gain',
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: _activityCard(
              icon: Icons.directions_run,
              color: Colors.purple,
              value: '12K',
              unit: 'Steps',
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _activityCard(
                icon: Icons.local_fire_department,
                color: Colors.red,
                value: '842',
                unit: 'Active Kcal',
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _activityCard(
                icon: Icons.location_on,
                color: Colors.blue,
                value: '8.5',
                unit: 'Kilometers',
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _activityCard(
                icon: Icons.terrain,
                color: Colors.green,
                value: '124',
                unit: 'Meters Gain',
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _activityCard(
                icon: Icons.directions_run,
                color: Colors.purple,
                value: '12K',
                unit: 'Steps',
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ============================================================
  // SINGLE ACTIVITY CARD
  // ============================================================

  Widget _activityCard({
    required IconData icon,
    required Color color,
    required String value,
    required String unit,
  }) {
    return ActivityCard(
      activityIcon: icon,
      iconColor: color,
      value: value,
      unit: unit,
      space1: 0,
      space2: 0,
    );
  }
}