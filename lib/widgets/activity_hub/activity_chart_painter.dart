import 'package:flutter/material.dart';
import '../../models/activity_data.dart';

class ActivityChartPainter extends CustomPainter {
  final List<ActivityData> data;
  final int selectedIndex;

  ActivityChartPainter({
    required this.data,
    required this.selectedIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) {
      return;
    }

    // =========================================================
    // CONFIGURATION
    // =========================================================

    final double columnWidth =
        size.width / data.length;

    final double barWidth =
        (columnWidth * 0.42).clamp(8.0, 32.0);

    final double maxBarHeight =
        size.height * 0.65;

    double maxValue = data
        .map((item) => item.value)
        .reduce(
          (a, b) => a > b ? a : b,
        );

    // Prevent division by zero.
    if (maxValue <= 0) {
      maxValue = 1;
    }

    // =========================================================
    // PAINTS
    // =========================================================

    final defaultBarPaint = Paint()
      ..color = const Color.fromARGB(
        255,
        243,
        212,
        202,
      )
      ..style = PaintingStyle.fill;

    final selectedBarPaint = Paint()
      ..color = const Color(0xFFFF7A45)
      ..style = PaintingStyle.fill;

    final linePaint = Paint()
      ..color = const Color(0xFFFF7A45)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final dotPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final dotBorderPaint = Paint()
      ..color = const Color(0xFFFF7A45)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // =========================================================
    // CALCULATE POSITIONS
    // =========================================================

    final List<Rect> barRects = [];
    final List<Offset> curvePoints = [];

    for (int i = 0; i < data.length; i++) {
      final double barHeight =
          (data[i].value / maxValue) *
              maxBarHeight;

      final double centerX =
          (i * columnWidth) +
          (columnWidth / 2);

      final double left =
          centerX - (barWidth / 2);

      final double right =
          centerX + (barWidth / 2);

      final double bottom = size.height;

      final double top =
          bottom - barHeight;

      barRects.add(
        Rect.fromLTRB(
          left,
          top,
          right,
          bottom,
        ),
      );

      curvePoints.add(
        Offset(
          centerX,
          top - 12,
        ),
      );
    }

    // =========================================================
    // DRAW BARS
    // =========================================================

    for (int i = 0; i < data.length; i++) {
      final rect = barRects[i];

      final rRect = RRect.fromRectAndRadius(
        rect,
        Radius.circular(
          barWidth / 2,
        ),
      );

      final bool selected =
          i == selectedIndex ||
          data[i].isSelected;

      final paint = selected
          ? selectedBarPaint
          : defaultBarPaint;

      canvas.drawRRect(
        rRect,
        paint,
      );
    }

    // =========================================================
    // DRAW CURVE
    // =========================================================

    if (curvePoints.length > 1) {
      final path = Path();

      path.moveTo(
        curvePoints[0].dx,
        curvePoints[0].dy,
      );

      for (
        int i = 0;
        i < curvePoints.length - 1;
        i++
      ) {
        final current =
            curvePoints[i];

        final next =
            curvePoints[i + 1];

        final double distance =
            next.dx - current.dx;

        final cp1 = Offset(
          current.dx + distance * 0.5,
          current.dy,
        );

        final cp2 = Offset(
          next.dx - distance * 0.5,
          next.dy,
        );

        path.cubicTo(
          cp1.dx,
          cp1.dy,
          cp2.dx,
          cp2.dy,
          next.dx,
          next.dy,
        );
      }

      canvas.drawPath(
        path,
        linePaint,
      );
    }

    // =========================================================
    // DRAW DOTS
    // =========================================================

    for (final point in curvePoints) {
      canvas.drawCircle(
        point,
        5,
        dotPaint,
      );

      canvas.drawCircle(
        point,
        5,
        dotBorderPaint,
      );
    }
  }

  @override
  bool shouldRepaint(
    covariant ActivityChartPainter oldDelegate,
  ) {
    return oldDelegate.data != data ||
        oldDelegate.selectedIndex != selectedIndex;
  }
}