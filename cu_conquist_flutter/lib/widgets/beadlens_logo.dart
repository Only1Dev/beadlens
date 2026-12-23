// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/app_theme.dart';

/// Custom precision optical reticle emblem representing a framed weld seam.
class BeadLensLogo extends StatelessWidget {
  const BeadLensLogo({super.key, this.size = 42});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: BeadLensTheme.surface,
        borderRadius: BorderRadius.circular(size * 0.24),
        border: Border.all(color: BeadLensTheme.border),
        boxShadow: BeadLensTheme.cardShadow,
      ),
      child: CustomPaint(
        painter: _BeadLensReticlePainter(),
      ),
    );
  }
}

class _BeadLensReticlePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bracketPaint = Paint()
      ..color = BeadLensTheme.textPrimary
      ..strokeWidth = w * 0.055
      ..strokeCap = StrokeCap.square
      ..style = PaintingStyle.stroke;

    final m = w * 0.22;
    final len = w * 0.16;

    // Corner framing brackets.
    canvas.drawPath(
      Path()
        ..moveTo(m, m + len)
        ..lineTo(m, m)
        ..lineTo(m + len, m)
        ..moveTo(w - m - len, m)
        ..lineTo(w - m, m)
        ..lineTo(w - m, m + len)
        ..moveTo(m, h - m - len)
        ..lineTo(m, h - m)
        ..lineTo(m + len, h - m)
        ..moveTo(w - m - len, h - m)
        ..lineTo(w - m, h - m)
        ..lineTo(w - m, h - m - len),
      bracketPaint,
    );

    // Copper stylized weld bead line across center.
    final beadPaint = Paint()
      ..color = BeadLensTheme.arcAmber
      ..strokeWidth = w * 0.085
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final cy = h * 0.5;
    final beadPath = Path()
      ..moveTo(w * 0.29, cy)
      ..quadraticBezierTo(w * 0.39, cy - h * 0.10, w * 0.50, cy)
      ..quadraticBezierTo(w * 0.61, cy + h * 0.10, w * 0.71, cy);
    canvas.drawPath(beadPath, beadPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Subtle architectural drafting dot-grid backdrop for editorial headers.
class DraftingGridPainter extends CustomPainter {
  const DraftingGridPainter({this.dotColor = const Color(0xFFCBC1B1)});

  final Color dotColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = dotColor.withValues(alpha: 0.45);
    const step = 22.0;
    for (var y = step / 2; y < size.height; y += step) {
      for (var x = step / 2; x < size.width; x += step) {
        canvas.drawCircle(Offset(x, y), 1.0, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
