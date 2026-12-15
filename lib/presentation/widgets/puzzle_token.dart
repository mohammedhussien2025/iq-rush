
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../domain/models/puzzle.dart';

class PuzzleToken extends StatelessWidget {
  const PuzzleToken({
    super.key,
    required this.token,
    this.size = 42,
  });

  final TokenSpec token;
  final double size;

  static const colors = <Color>[
    Color(0xFF8B7CFF),
    Color(0xFF5DE0B1),
    Color(0xFFFFC857),
    Color(0xFFFF806E),
    Color(0xFF62B9FF),
    Color(0xFFFFB58C),
  ];

  @override
  Widget build(BuildContext context) {
    final color = colors[token.color % colors.length];

    return SizedBox(
      width: size,
      height: size,
      child: Center(
        child: Transform.rotate(
          angle: token.rotationTurns * math.pi / 2,
          child: CustomPaint(
            size: Size.square(size * 0.78),
            painter: _TokenPainter(
              shape: token.shape,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}

class _TokenPainter extends CustomPainter {
  const _TokenPainter({
    required this.shape,
    required this.color,
  });

  final TokenShape shape;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide * 0.43;

    switch (shape) {
      case TokenShape.circle:
        canvas.drawCircle(center, radius, paint);
        break;

      case TokenShape.roundedSquare:
        final square = Rect.fromCenter(
          center: center,
          width: radius * 1.65,
          height: radius * 1.65,
        );

        canvas.drawRRect(
          RRect.fromRectAndRadius(
            square,
            Radius.circular(radius * 0.28),
          ),
          paint,
        );
        break;

      case TokenShape.triangle:
        final path = Path()
          ..moveTo(center.dx, center.dy - radius)
          ..lineTo(center.dx + radius, center.dy + radius * 0.8)
          ..lineTo(center.dx - radius, center.dy + radius * 0.8)
          ..close();

        canvas.drawPath(path, paint);
        break;

      case TokenShape.diamond:
        final path = Path()
          ..moveTo(center.dx, center.dy - radius)
          ..lineTo(center.dx + radius, center.dy)
          ..lineTo(center.dx, center.dy + radius)
          ..lineTo(center.dx - radius, center.dy)
          ..close();

        canvas.drawPath(path, paint);
        break;

      case TokenShape.hexagon:
        canvas.drawPath(
          _polygon(center, radius, 6),
          paint,
        );
        break;

      case TokenShape.star:
        canvas.drawPath(
          _star(center, radius),
          paint,
        );
        break;
    }
  }

  Path _polygon(Offset center, double radius, int sides) {
    final path = Path();

    for (var i = 0; i < sides; i++) {
      final angle = -math.pi / 2 + i * 2 * math.pi / sides;

      final point = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    return path..close();
  }

  Path _star(Offset center, double radius) {
    final path = Path();

    for (var i = 0; i < 10; i++) {
      final angle = -math.pi / 2 + i * math.pi / 5;
      final currentRadius = i.isEven ? radius : radius * 0.43;

      final point = Offset(
        center.dx + currentRadius * math.cos(angle),
        center.dy + currentRadius * math.sin(angle),
      );

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    return path..close();
  }

  @override
  bool shouldRepaint(covariant _TokenPainter oldDelegate) {
    return oldDelegate.shape != shape ||
        oldDelegate.color != color;
  }
}
