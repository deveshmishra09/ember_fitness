import 'package:flutter/material.dart';

class ActivityCard extends StatelessWidget {
  final IconData? activityIcon;
  final String value;
  final String unit;
  final double space1;
  final double space2;
  final Color? iconColor;

  const ActivityCard({
    super.key,
    required this.activityIcon,
    required this.value,
    required this.unit,
    required this.space1,
    required this.space2,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final bool small = width < 180;

        final double horizontalPadding = small ? 14 : 20;

        final double iconSize = small ? 26 : 30;

        final double valueSize = small ? 26 : 30;

        return Card(
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          color: const Color.fromARGB(
            255,
            230,
            230,
            234,
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              20,
              horizontalPadding,
              16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ICON
                Icon(
                  activityIcon,
                  size: iconSize,
                  color: iconColor,
                ),

                SizedBox(height: space1),

                // VALUE
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: valueSize,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: space2),

                // UNIT
                Text(
                  unit,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.w300,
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