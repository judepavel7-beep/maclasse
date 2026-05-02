import 'package:flutter/material.dart';
import 'etudiants_screen.dart';
import 'profil_screen.dart';

class HomeScreen extends StatefulWidget {
  final Map<String, dynamic>? user;
  const HomeScreen({super.key, this.user});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final username = widget.user?['username'] ?? 'Alex';
    final pages = [
      _HomeTab(user: widget.user, onEtudiants: () => setState(() => _index = 1)),
      const EtudiantScreen(),
      const _EmptyTab(icon: Icons.chat_bubble_outline, label: 'Messages'),
      const _EmptyTab(icon: Icons.calendar_today_outlined, label: 'Planning'),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(children: [
          Container(
            width: 32, height: 32,
            decoration: BoxDecoration(color: const Color(0xFF4A6CF7), borderRadius: BorderRadius.circular(9)),
            child: const Icon(Icons.school, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 10),
          const Text('Ma classe SIL2',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        ]),
        actions: [
          const Icon(Icons.notifications_none_outlined, color: Color(0xFF1A1A2E), size: 22),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => ProfilScreen(user: widget.user))),
            child: Container(
              margin: const EdgeInsets.only(right: 14),
              width: 32, height: 32,
              decoration: BoxDecoration(
                  shape: BoxShape.circle, color: const Color(0xFF4A6CF7).withOpacity(0.15)),
              child: Center(
                child: Text(
                  username.isNotEmpty ? username[0].toUpperCase() : 'A',
                  style: const TextStyle(
                      color: Color(0xFF4A6CF7), fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
            ),
          ),
        ],
      ),
      body: pages[_index],
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE8E8E8), width: 1),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, -2))],
        ),
        child: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          selectedItemColor: const Color(0xFF4A6CF7),
          unselectedItemColor: Colors.grey,
          selectedFontSize: 10,
          unselectedFontSize: 10,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded, size: 22), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.people_outline, size: 22), label: 'Etudiant'),
            BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline, size: 22), label: 'Messages'),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined, size: 22), label: 'Planning'),
          ],
        ),
      ),
    );
  }
}

// ── Onglet Home ───────────────────────────────────────────────────────────────
class _HomeTab extends StatelessWidget {
  final Map<String, dynamic>? user;
  final VoidCallback onEtudiants;
  const _HomeTab({this.user, required this.onEtudiants});

  @override
  Widget build(BuildContext context) {
    final username = user?['username'] ?? 'Alex';
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Bonjour, $username !',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        const Text("Prêt pour vos sessions d'aujourd'hui ?",
            style: TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 16),

        // Carte prochain cours — fond bleu
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF4A6CF7),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(5)),
                child: const Text('PROCHAIN COURS',
                    style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold,
                        color: Colors.white, letterSpacing: 0.5)),
              ),
              const Icon(Icons.more_horiz, color: Colors.white70, size: 18),
            ]),
            const SizedBox(height: 10),
            const Text('Programmation mobile Flutter',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
            const Text('Prof : Zoukil OGUNDE',
                style: TextStyle(fontSize: 11, color: Colors.white70)),
            const SizedBox(height: 10),
            const Wrap(spacing: 12, children: [
              _IconText(icon: Icons.calendar_today_outlined, text: '16 Avril 2026'),
              _IconText(icon: Icons.access_time, text: '14:30 - 16:00'),
              _IconText(icon: Icons.location_on_outlined, text: 'Amphi C'),
            ]),
          ]),
        ),
        const SizedBox(height: 12),

        // Étudiants suivis
        _Card(child: Row(children: [
          Container(width: 40, height: 40,
              decoration: BoxDecoration(color: const Color(0xFFE8F0FE), borderRadius: BorderRadius.circular(11)),
              child: const Icon(Icons.people_outline, color: Color(0xFF4A6CF7), size: 20)),
          const SizedBox(width: 12),
          const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Étudiants suivis', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
            Text('✓ à cette semaine', style: TextStyle(fontSize: 11, color: Colors.grey)),
          ]),
          const Spacer(),
          const Text('24', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        ])),
        const SizedBox(height: 16),

        const Text('Raccourcis rapides',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 10),

        _ShortcutRow(icon: Icons.people_outline, iconColor: const Color(0xFF4A6CF7),
            iconBg: const Color(0xFFE8F0FE), title: 'Liste des étudiants',
            subtitle: 'Gérez vos camarades', onTap: onEtudiants),
        const SizedBox(height: 8),
        _ShortcutRow(icon: Icons.chat_bubble_outline, iconColor: const Color(0xFF4CAF50),
            iconBg: const Color(0xFFE8F5E9), title: 'Messages',
            subtitle: '3 nouvelles notifications', onTap: () {}),
        const SizedBox(height: 8),
        _ShortcutRow(icon: Icons.calendar_today_outlined, iconColor: const Color(0xFFFF9800),
            iconBg: const Color(0xFFFFF3E0), title: 'Planning',
            subtitle: 'Voir emploi du temps', onTap: () {}),
        const SizedBox(height: 16),

        // Progression en cercle
        _Card(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Progression du semestre',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
          const SizedBox(height: 12),
          Row(children: [
            SizedBox(
              width: 80, height: 80,
              child: Stack(alignment: Alignment.center, children: [
                SizedBox(
                  width: 80, height: 80,
                  child: CircularProgressIndicator(
                    value: 0.75,
                    strokeWidth: 8,
                    backgroundColor: const Color(0xFFE8F0FE),
                    valueColor: const AlwaysStoppedAnimation(Color(0xFF4A6CF7)),
                  ),
                ),
                const Text('75%',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF4A6CF7))),
              ]),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Vous avez complété 12 des 16 modules prévus. Continuez sur cette lancée pour valider votre année avec mention !',
                    style: TextStyle(fontSize: 11, color: Colors.grey, height: 1.4)),
                SizedBox(height: 10),
                Wrap(spacing: 6, children: [
                  _Chip(label: 'Semestre : 12', color: Color(0xFF4A6CF7)),
                  _Chip(label: 'En cours : 4', color: Color(0xFFFF9800)),
                ]),
              ]),
            ),
          ]),
        ])),
        const SizedBox(height: 16),
      ]),
    );
  }
}

class _IconText extends StatelessWidget {
  final IconData icon;
  final String text;
  const _IconText({required this.icon, required this.text});
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, size: 12, color: Colors.white70),
    const SizedBox(width: 3),
    Text(text, style: const TextStyle(fontSize: 10, color: Colors.white70)),
  ]);
}

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
    ),
    child: child,
  );
}

class _ShortcutRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor, iconBg;
  final String title, subtitle;
  final VoidCallback onTap;
  const _ShortcutRow({required this.icon, required this.iconColor, required this.iconBg,
      required this.title, required this.subtitle, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: _Card(child: Row(children: [
      Container(width: 38, height: 38,
          decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: iconColor, size: 20)),
      const SizedBox(width: 12),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
        Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ]),
      const Spacer(),
      const Icon(Icons.chevron_right, color: Colors.grey, size: 18),
    ])),
  );
}

class _Chip extends StatelessWidget {
  final String label;
  final Color color;
  const _Chip({required this.label, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
    decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
    child: Text(label, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w600)),
  );
}

class _EmptyTab extends StatelessWidget {
  final IconData icon;
  final String label;
  const _EmptyTab({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => Center(
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, size: 56, color: const Color(0xFF4A6CF7)),
      const SizedBox(height: 14),
      Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
    ]),
  );
}