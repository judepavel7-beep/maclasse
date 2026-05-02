import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 50),
              const Text(
                'Welcome',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Slash Flutter provides extraordinary flutter\ntutorials. Do Subscribe!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Colors.grey, height: 1.5),
              ),
              Expanded(
                child: Center(
                  child: CustomPaint(
                    size: const Size(220, 220),
                    painter: _WelcomeIllustration(),
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () => Navigator.pushNamed(context, '/login'),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF4A6CF7), width: 1.5),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25)),
                  ),
                  child: const Text('Login',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF4A6CF7))),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/signup'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A6CF7),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25)),
                    elevation: 0,
                  ),
                  child: const Text('Sign up',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.white)),
                ),
              ),
              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeIllustration extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..style = PaintingStyle.fill;
    final cx = size.width / 2;
    final cy = size.height / 2;

    // Sol ellipse
    p.color = const Color(0xFFE8F0FE);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, cy + 75), width: 180, height: 30), p);

    // Jambes
    p.color = const Color(0xFF1A1A2E);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - 18, cy + 30, 13, 36), const Radius.circular(6)), p);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx + 5, cy + 30, 13, 36), const Radius.circular(6)), p);
    // Chaussures
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - 21, cy + 60, 20, 8), const Radius.circular(4)), p);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx + 3, cy + 60, 20, 8), const Radius.circular(4)), p);

    // Corps
    p.color = const Color(0xFF4A6CF7);
    final body = Path()
      ..moveTo(cx - 22, cy - 18)
      ..lineTo(cx - 22, cy + 32)
      ..quadraticBezierTo(cx, cy + 38, cx + 22, cy + 32)
      ..lineTo(cx + 22, cy - 18)
      ..close();
    canvas.drawPath(body, p);

    // Bras gauche
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - 38, cy - 12, 17, 36), const Radius.circular(8)), p);

    // Bras droit
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx + 22, cy - 12, 16, 30), const Radius.circular(8)), p);

    // Document / livre dans la main gauche
    p.color = Colors.white;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - 58, cy - 22, 24, 32), const Radius.circular(3)), p);
    p.color = const Color(0xFF4A6CF7);
    canvas.drawLine(Offset(cx - 46, cy - 22), Offset(cx - 46, cy + 10), Paint()..color = const Color(0xFF4A6CF7)..strokeWidth = 1);
    for (int i = 0; i < 4; i++) {
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - 53, cy - 17 + i * 7.0, 14, 2), const Radius.circular(1)), p);
    }

    // Tête
    p.color = const Color(0xFFFDBCB4);
    canvas.drawCircle(Offset(cx, cy - 36), 18, p);

    // Cheveux
    p.color = const Color(0xFF2D1B00);
    final hair = Path()
      ..moveTo(cx - 17, cy - 46)
      ..quadraticBezierTo(cx, cy - 62, cx + 17, cy - 46)
      ..quadraticBezierTo(cx + 20, cy - 38, cx + 18, cy - 28)
      ..quadraticBezierTo(cx + 10, cy - 42, cx, cy - 46)
      ..quadraticBezierTo(cx - 10, cy - 42, cx - 18, cy - 28)
      ..quadraticBezierTo(cx - 20, cy - 38, cx - 17, cy - 46)
      ..close();
    canvas.drawPath(hair, p);

    // Plante gauche
    final stemP = Paint()
      ..color = const Color(0xFF4CAF50)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(cx - 68, cy + 68), Offset(cx - 68, cy + 20), stemP);
    canvas.drawLine(Offset(cx - 68, cy + 42), Offset(cx - 80, cy + 28), stemP);
    canvas.drawLine(Offset(cx - 68, cy + 34), Offset(cx - 56, cy + 22), stemP);
    p.color = const Color(0xFF66BB6A);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx - 82, cy + 26), width: 18, height: 11), p);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx - 54, cy + 20), width: 18, height: 11), p);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx - 68, cy + 16), width: 14, height: 10), p);
    // Pot
    p.color = const Color(0xFFFF8A65);
    final pot = Path()
      ..moveTo(cx - 78, cy + 68)
      ..lineTo(cx - 58, cy + 68)
      ..lineTo(cx - 61, cy + 82)
      ..lineTo(cx - 75, cy + 82)
      ..close();
    canvas.drawPath(pot, p);

    // Points déco
    p.color = const Color(0xFF4A6CF7).withOpacity(0.35);
    canvas.drawCircle(Offset(cx + 55, cy - 50), 4, p);
    p.color = const Color(0xFFFFB74D).withOpacity(0.5);
    canvas.drawCircle(Offset(cx + 68, cy - 30), 5, p);
    p.color = const Color(0xFF4A6CF7).withOpacity(0.25);
    canvas.drawCircle(Offset(cx + 62, cy - 10), 3, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}