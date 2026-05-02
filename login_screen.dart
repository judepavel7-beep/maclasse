import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _clearFields() {
    _emailCtrl.clear();
    _passCtrl.clear();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final user = await DatabaseHelper.instance.loginUser(
      email: _emailCtrl.text.trim(),
      password: _passCtrl.text,
    );
    setState(() => _loading = false);
    if (!mounted) return;
    if (user != null) {
      Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false, arguments: user);
    } else {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(children: [
            Icon(Icons.error_outline, color: Colors.red),
            SizedBox(width: 8),
            Text('Erreur de connexion', style: TextStyle(fontSize: 15)),
          ]),
          content: const Text('Email ou mot de passe incorrect.\nVeuillez réessayer.',
              style: TextStyle(fontSize: 13, color: Colors.grey)),
          actions: [
            TextButton(
              onPressed: () { Navigator.pop(ctx); _clearFields(); },
              child: const Text('OK', style: TextStyle(color: Color(0xFF4A6CF7))),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 50),
                      const Center(child: Text('Login',
                          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E)))),
                      const SizedBox(height: 6),
                      const Center(child: Text('Login to your account',
                          style: TextStyle(fontSize: 13, color: Colors.grey))),
                      const SizedBox(height: 32),
                      const Text('Email', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF1A1A2E))),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        decoration: _dec(),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'Champ obligatoire' : null,
                      ),
                      const SizedBox(height: 18),
                      const Text('Password', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF1A1A2E))),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _passCtrl,
                        obscureText: _obscure,
                        decoration: _dec().copyWith(
                          suffixIcon: IconButton(
                            icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                color: Colors.grey, size: 20),
                            onPressed: () => setState(() => _obscure = !_obscure),
                          ),
                        ),
                        validator: (v) => (v == null || v.isEmpty) ? 'Champ obligatoire' : null,
                      ),
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity, height: 50,
                        child: ElevatedButton(
                          onPressed: _loading ? null : _login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4A6CF7),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                            elevation: 0,
                          ),
                          child: _loading
                              ? const SizedBox(width: 22, height: 22,
                                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                              : const Text('Login',
                                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account? ",
                                style: TextStyle(color: Colors.grey, fontSize: 13)),
                            GestureDetector(
                              onTap: () => Navigator.pushNamed(context, '/signup'),
                              child: const Text('Sign up',
                                  style: TextStyle(color: Color(0xFF4A6CF7), fontWeight: FontWeight.bold, fontSize: 13)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Illustration femme avec cadenas
              SizedBox(
                height: 180,
                child: CustomPaint(
                  size: const Size(double.infinity, 180),
                  painter: _LoginIllustration(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _dec() => InputDecoration(
    filled: true,
    fillColor: const Color(0xFFF5F5F5),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 1)),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF4A6CF7), width: 1.5)),
    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.red, width: 1)),
    focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.red, width: 1.5)),
  );
}

class _LoginIllustration extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..style = PaintingStyle.fill;
    final cx = size.width / 2;
    final cy = size.height / 2 + 10;

    // Sol
    p.color = const Color(0xFFF0F0F0);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, cy + 52), width: 160, height: 18), p);

    // Jambes
    p.color = const Color(0xFF1A1A2E);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - 18, cy + 20, 13, 34), const Radius.circular(6)), p);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx + 5, cy + 20, 13, 34), const Radius.circular(6)), p);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - 21, cy + 50, 18, 7), const Radius.circular(3)), p);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx + 3, cy + 50, 18, 7), const Radius.circular(3)), p);

    // Corps / robe
    p.color = const Color(0xFF4A6CF7);
    final body = Path()
      ..moveTo(cx - 24, cy - 22)
      ..lineTo(cx - 28, cy + 22)
      ..lineTo(cx + 28, cy + 22)
      ..lineTo(cx + 24, cy - 22)
      ..close();
    canvas.drawPath(body, p);

    // Bras gauche
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - 38, cy - 16, 15, 30), const Radius.circular(7)), p);
    // Bras droit
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx + 24, cy - 16, 15, 26), const Radius.circular(7)), p);

    // Tête
    p.color = const Color(0xFFFDBCB4);
    canvas.drawCircle(Offset(cx, cy - 38), 18, p);

    // Cheveux longs
    p.color = const Color(0xFF1A1A2E);
    final hair = Path()
      ..moveTo(cx - 18, cy - 50)
      ..quadraticBezierTo(cx, cy - 64, cx + 18, cy - 50)
      ..quadraticBezierTo(cx + 22, cy - 40, cx + 18, cy - 22)
      ..lineTo(cx + 18, cy - 22)
      ..quadraticBezierTo(cx + 14, cy - 44, cx, cy - 46)
      ..quadraticBezierTo(cx - 14, cy - 44, cx - 18, cy - 22)
      ..quadraticBezierTo(cx - 22, cy - 40, cx - 18, cy - 50)
      ..close();
    canvas.drawPath(hair, p);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx - 22, cy - 42, 6, 38), const Radius.circular(3)), p);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx + 16, cy - 42, 6, 34), const Radius.circular(3)), p);

    // Cadenas
    p.color = const Color(0xFFFFB74D);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx + 44, cy - 42, 30, 24), const Radius.circular(5)), p);
    final arcP = Paint()
      ..color = const Color(0xFFFFB74D)
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCenter(center: Offset(cx + 59, cy - 42), width: 22, height: 22), 3.14, 3.14, false, arcP);
    p.color = Colors.white;
    canvas.drawCircle(Offset(cx + 59, cy - 30), 5, p);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx + 57, cy - 30, 4, 7), const Radius.circular(1)), p);

    // Plante droite
    final stemP = Paint()
      ..color = const Color(0xFF4CAF50)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(cx + 70, cy + 52), Offset(cx + 70, cy + 14), stemP);
    canvas.drawLine(Offset(cx + 70, cy + 30), Offset(cx + 82, cy + 18), stemP);
    canvas.drawLine(Offset(cx + 70, cy + 22), Offset(cx + 58, cy + 12), stemP);
    p.color = const Color(0xFF66BB6A);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx + 84, cy + 16), width: 18, height: 11), p);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx + 56, cy + 10), width: 18, height: 11), p);
    p.color = const Color(0xFFFF8A65);
    final pot = Path()
      ..moveTo(cx + 62, cy + 52)
      ..lineTo(cx + 78, cy + 52)
      ..lineTo(cx + 75, cy + 64)
      ..lineTo(cx + 65, cy + 64)
      ..close();
    canvas.drawPath(pot, p);

    // Points déco gauche
    p.color = const Color(0xFF4A6CF7).withOpacity(0.35);
    canvas.drawCircle(Offset(cx - 68, cy - 30), 4, p);
    p.color = const Color(0xFFFFB74D).withOpacity(0.5);
    canvas.drawCircle(Offset(cx - 58, cy - 10), 3, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}