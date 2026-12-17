import 'package:flutter/material.dart';
import '../../models/activity_data.dart';
import 'activity_chart_painter.dart';

class ActivityChart extends StatelessWidget {
  final List<ActivityData> data;
  final int selectedIndex;

  const ActivityChart({
    super.key,
    required this.data,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double availableWidth = constraints.maxWidth;

        // Give every bar enough space.
        //
        // On small screens, a month can have 28-31 bars,
        // so the chart becomes horizontally scrollable.
        final double minimumChartWidth =
            data.length * 38.0;

        final double chartWidth = minimumChartWidth > availableWidth
            ? minimumChartWidth
            : availableWidth;

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: data.length * 38.0 > availableWidth
              ? const BouncingScrollPhysics()
              : const NeverScrollableScrollPhysics(),
          child: SizedBox(
            width: chartWidth,
            child: Column(
              children: [
                CustomPaint(
                  size: Size(
                    chartWidth,
                    180,
                  ),
                  painter: ActivityChartPainter(
                    data: data,
                    selectedIndex: selectedIndex,
                  ),
                ),

                const SizedBox(height: 12),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceAround,
                    children: List.generate(
                      data.length,
                      (index) {
                        final item = data[index];

                        final bool isSelected =
                            index == selectedIndex;

                        return SizedBox(
                          width: 30,
                          child: Center(
                            child: Text(
                              item.day,
                              maxLines: 1,
                              overflow:
                                  TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: data.length > 20
                                    ? 9
                                    : 12,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: isSelected
                                    ? const Color(
                                        0xFFFF7A45,
                                      )
                                    : Colors.black,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}