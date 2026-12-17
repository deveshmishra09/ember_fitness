import 'package:flutter/material.dart';

class CuteHeart extends StatelessWidget {
  const CuteHeart({
    super.key,
    this.size = 120,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: CuteHeartPainter(),
      ),
    );
  }
}

class CuteHeartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 120;

    canvas.save();
    canvas.scale(scale);

    // -------------------------
    // Paints
    // -------------------------

    final heartPaint = Paint()
      ..color = const Color(0xFFFF7968)
      ..style = PaintingStyle.fill;

    final outlinePaint = Paint()
      ..color = const Color(0xFF7A4A42)
      ..strokeWidth = 2.2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // -------------------------
    // Heart body
    // -------------------------

    final heart = Path();

    heart.moveTo(60, 78);

    heart.cubicTo(
      52, 72,
      25, 58,
      25, 38,
    );

    heart.cubicTo(
      25, 24,
      40, 18,
      50, 25,
    );

    heart.cubicTo(
      54, 27,
      57, 31,
      60, 35,
    );

    heart.cubicTo(
      63, 31,
      66, 27,
      70, 25,
    );

    heart.cubicTo(
      80, 18,
      95, 24,
      95, 38,
    );

    heart.cubicTo(
      95, 58,
      68, 72,
      60, 78,
    );

    heart.close();

    canvas.drawPath(heart, heartPaint);
    canvas.drawPath(heart, outlinePaint);

    // -------------------------
    // Heart decorative lines
    // -------------------------

    final decorationPaint = Paint()
      ..color = const Color(0xFFB84E45)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final line1 = Path();
    line1.moveTo(30, 34);
    line1.cubicTo(43, 38, 54, 38, 60, 34);
    line1.cubicTo(67, 39, 79, 39, 91, 34);

    canvas.drawPath(line1, decorationPaint);

    final line2 = Path();
    line2.moveTo(33, 43);
    line2.cubicTo(44, 46, 52, 46, 60, 42);
    line2.cubicTo(68, 46, 77, 46, 87, 43);

    canvas.drawPath(line2, decorationPaint);

    // -------------------------
    // Eyes
    // -------------------------

    final eyePaint = Paint()
      ..color = const Color(0xFF4D3532)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      const Offset(48, 51),
      2,
      eyePaint,
    );

    canvas.drawCircle(
      const Offset(72, 51),
      2,
      eyePaint,
    );

    // -------------------------
    // Smile
    // -------------------------

    final smile = Path();

    smile.moveTo(53, 58);

    smile.quadraticBezierTo(
      60,
      65,
      67,
      58,
    );

    canvas.drawPath(smile, outlinePaint);

    // -------------------------
    // Left arm
    // -------------------------

    final armPaint = Paint()
      ..color = const Color(0xFF7A4A42)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final leftArm = Path();

    leftArm.moveTo(27, 48);

    leftArm.cubicTo(
      20,
      47,
      18,
      54,
      14,
      52,
    );

    canvas.drawPath(leftArm, armPaint);

    // Left hand
    canvas.drawLine(
      const Offset(14, 52),
      const Offset(12, 50),
      armPaint,
    );

    canvas.drawLine(
      const Offset(14, 52),
      const Offset(12, 54),
      armPaint,
    );

    // -------------------------
    // Right arm
    // -------------------------

    final rightArm = Path();

    rightArm.moveTo(93, 48);

    rightArm.cubicTo(
      100,
      47,
      102,
      54,
      106,
      52,
    );

    canvas.drawPath(rightArm, armPaint);

    canvas.drawLine(
      const Offset(106, 52),
      const Offset(108, 50),
      armPaint,
    );

    canvas.drawLine(
      const Offset(106, 52),
      const Offset(108, 54),
      armPaint,
    );

    // -------------------------
    // Legs
    // -------------------------

    canvas.drawLine(
      const Offset(51, 72),
      const Offset(48, 87),
      armPaint,
    );

    canvas.drawLine(
      const Offset(69, 72),
      const Offset(72, 87),
      armPaint,
    );

    // -------------------------
    // Feet
    // -------------------------

    canvas.drawLine(
      const Offset(48, 87),
      const Offset(43, 88),
      armPaint,
    );

    canvas.drawLine(
      const Offset(72, 87),
      const Offset(77, 88),
      armPaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}