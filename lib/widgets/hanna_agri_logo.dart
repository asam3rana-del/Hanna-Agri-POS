import 'package:flutter/material.dart';

/// Hanna Software Series — Agri ka HD logo (app icon jaisa, series ka andaaz): khet jaisa sabz background,
/// patli gold ring, gold "H" ke do sutoon, beech mein ugta pauda.
/// Asal design: app_icon/hanna_agri_icon.svg (512 x 512) — yahan usi naap se CustomPaint.
class HannaAgriLogo extends StatelessWidget {
  const HannaAgriLogo({super.key, this.size = 64, this.glow = false});

  final double size;

  /// Gold chamak (hero / license / about par).
  final bool glow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.22),
        boxShadow: [
          if (glow) BoxShadow(color: const Color(0xFFE3B861).withValues(alpha: 0.35), blurRadius: size * 0.4),
          BoxShadow(color: Colors.black.withValues(alpha: 0.28), blurRadius: size * 0.12, offset: Offset(0, size * 0.04)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.22),
        child: CustomPaint(size: Size.square(size), painter: const _LogoPainter()),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  const _LogoPainter();

  Paint _vgrad(Rect r, List<Color> colors, [List<double>? stops]) => Paint()
    ..isAntiAlias = true
    ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors, stops: stops)
        .createShader(r);

  void _shadowPath(Canvas canvas, Path p) {
    canvas.drawPath(
      p.shift(const Offset(0, 5)),
      Paint()
        ..isAntiAlias = true
        ..color = Colors.black.withValues(alpha: 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 512, size.height / 512);
    const full = Rect.fromLTWH(0, 0, 512, 512);

    // Background: khet sabz radial (Hanna series: har app ka apna rang)
    canvas.drawRect(
      full,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0, -0.24),
          radius: 0.75,
          colors: [Color(0xFF8DB43A), Color(0xFF3F6414), Color(0xFF142206)],
          stops: [0, 0.6, 1],
        ).createShader(full),
    );

    // Patli gold ring
    canvas.drawCircle(
      const Offset(256, 256),
      222,
      Paint()
        ..isAntiAlias = true
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFBE7A6), Color(0xFFE1B45A), Color(0xFFB98632), Color(0xFFF3D58C)],
          stops: [0, 0.45, 0.75, 1],
        ).createShader(const Rect.fromLTWH(34, 34, 444, 444)),
    );

    // Gold "H" sutoon
    final left = Path()
      ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(136, 124, 60, 264), const Radius.circular(30)));
    final right = Path()
      ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(316, 124, 60, 264), const Radius.circular(30)));
    const goldV = [Color(0xFFFCEBB3), Color(0xFFDDAE52), Color(0xFFA9772A)];
    _shadowPath(canvas, left);
    _shadowPath(canvas, right);
    canvas.drawPath(left, _vgrad(left.getBounds(), goldV, const [0, 0.5, 1]));
    canvas.drawPath(right, _vgrad(right.getBounds(), goldV, const [0, 0.5, 1]));

    // Beech mein pauda: danthal + do patte
    final plant = sproutPath();
    _shadowPath(canvas, plant);
    canvas.drawPath(plant, _vgrad(plant.getBounds(), const [Color(0xFFFFFFFF), Color(0xFFCFE8A0)]));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LogoPainter old) => false;
}

/// Ugta hua pauda (512 x 512 icon ke naap mein): danthal, baayan aur daayan patta.
Path sproutPath() {
  final stem = Path()
    ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(249, 236, 14, 104), const Radius.circular(7)));
  final left = Path()
    ..moveTo(256, 288)
    ..cubicTo(216, 288, 202, 254, 205, 214)
    ..cubicTo(242, 217, 259, 244, 256, 288)
    ..close();
  final right = Path()
    ..moveTo(256, 254)
    ..cubicTo(254, 206, 274, 180, 307, 174)
    ..cubicTo(311, 220, 292, 252, 256, 254)
    ..close();
  return Path.combine(PathOperation.union, Path.combine(PathOperation.union, stem, left), right);
}

/// Chhota ek-rang pauda (cards, watermark).
class AgriMark extends StatelessWidget {
  const AgriMark({super.key, this.size = 24, this.color = const Color(0xFF4F7320)});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size.square(size), painter: _AgriMarkPainter(color));
}

class _AgriMarkPainter extends CustomPainter {
  const _AgriMarkPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // Nishaan ka dabba: x 205..308, y 174..340 — oonchai ke hisaab se, beech mein.
    final k = size.height / 166;
    canvas.save();
    canvas.translate((size.width - 103 * k) / 2, 0);
    canvas.scale(k);
    canvas.translate(-205, -174);
    final paint = Paint()
      ..isAntiAlias = true
      ..color = color;
    canvas.drawPath(sproutPath(), paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _AgriMarkPainter old) => old.color != color;
}
