import 'package:flutter/material.dart';

class DurationCard extends StatelessWidget {
  final IconData? durationIcon;
  final String title;
  final String duration;
  final String hour;
  final IconData? descriptionIcon;
  final String description;

  const DurationCard({
    super.key,
    required this.durationIcon,
    required this.title,
    required this.hour,
    required this.duration,
    required this.description,
    required this.descriptionIcon,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;

        // Responsive values
        final bool isSmall = width < 300;
        final bool isLarge = width >= 600;

        final double horizontalPadding = isSmall
            ? 14
            : isLarge
                ? 24
                : 18;

        final double durationFontSize = isSmall
            ? 42
            : isLarge
                ? 52
                : 48;

        final double hourFontSize = isSmall
            ? 18
            : isLarge
                ? 21
                : 20;

        final double descriptionFontSize = isSmall
            ? 10
            : 12;

        return Card(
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
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              20,
              horizontalPadding,
              20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ------------------------------------------------
                // TITLE
                // ------------------------------------------------

                Row(
                  children: [
                    Icon(
                      durationIcon,
                      size: 15,
                      color: Colors.white,
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                // ------------------------------------------------
                // DURATION
                // ------------------------------------------------

                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Flexible(
                      child: Text(
                        duration,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: durationFontSize,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(width: 5),

                    Text(
                      hour,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: hourFontSize,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // ------------------------------------------------
                // DESCRIPTION
                // ------------------------------------------------

                Container(
                  constraints: BoxConstraints(
                    maxWidth: width - (horizontalPadding * 2),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.04),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        descriptionIcon,
                        size: 15,
                        color: Colors.white,
                      ),

                      const SizedBox(width: 8),

                      Flexible(
                        child: Text(
                          description,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: descriptionFontSize,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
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