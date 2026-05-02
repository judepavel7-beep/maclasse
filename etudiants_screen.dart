import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class EtudiantScreen extends StatefulWidget {
  const EtudiantScreen({super.key});

  @override
  State<EtudiantScreen> createState() => _EtudiantScreenState();
}

class _EtudiantScreenState extends State<EtudiantScreen> {
  final _searchController = TextEditingController();
  List<Map<String, dynamic>> _etudiants = [];
  List<Map<String, dynamic>> _filtered = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEtudiants();
  }

  Future<void> _loadEtudiants() async {
    final data = await DatabaseHelper.instance.getAllEtudiants();
    setState(() {
      _etudiants = data;
      _filtered = data;
      _isLoading = false;
    });
  }

  void _onSearch(String query) async {
    if (query.isEmpty) {
      setState(() => _filtered = _etudiants);
    } else {
      final result = await DatabaseHelper.instance.searchEtudiants(query);
      setState(() => _filtered = result);
    }
  }

  void _showAddEtudiantDialog() {
    final nomCtrl = TextEditingController();
    final prenomCtrl = TextEditingController();
    final telCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Ajouter un étudiant',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dialogField(nomCtrl, 'Nom', Icons.person_outline),
                const SizedBox(height: 10),
                _dialogField(prenomCtrl, 'Prénom', Icons.person_outline),
                const SizedBox(height: 10),
                _dialogField(telCtrl, 'Téléphone', Icons.phone_outlined,
                    keyboardType: TextInputType.phone),
                const SizedBox(height: 10),
                _dialogField(emailCtrl, 'Email', Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Annuler', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () async {
              if (nomCtrl.text.isNotEmpty && prenomCtrl.text.isNotEmpty) {
                await DatabaseHelper.instance.insertEtudiant(
                  nom: nomCtrl.text.trim(),
                  prenom: prenomCtrl.text.trim(),
                  telephone: telCtrl.text.trim(),
                  email: emailCtrl.text.trim(),
                );
                if (ctx.mounted) Navigator.pop(ctx);
                await _loadEtudiants();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4A6CF7),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 0,
            ),
            child: const Text('Ajouter',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _dialogField(
    TextEditingController ctrl,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: ctrl,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 18, color: const Color(0xFF4A6CF7)),
        filled: true,
        fillColor: const Color(0xFFF5F5F5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = _etudiants.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Row(
          children: [
            Icon(Icons.menu, color: Color(0xFF1A1A2E), size: 22),
            SizedBox(width: 12),
            Text(
              'mes camarades',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),
          ],
        ),
        actions: [
          // Bouton ajouter (optionnel - paramètres)
          IconButton(
            icon: const Icon(Icons.person_add_outlined,
                color: Color(0xFF4A6CF7)),
            onPressed: _showAddEtudiantDialog,
            tooltip: 'Ajouter un étudiant',
          ),
          Container(
            margin: const EdgeInsets.only(right: 16),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF4A6CF7).withOpacity(0.15),
            ),
            child: const Icon(Icons.person_outline,
                color: Color(0xFF4A6CF7), size: 20),
          ),
        ],
      ),
      body: Column(
        children: [
          // Barre de recherche
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearch,
              decoration: InputDecoration(
                hintText: 'Rechercher un étudiant...',
                hintStyle:
                    const TextStyle(color: Colors.grey, fontSize: 14),
                prefixIcon: const Icon(Icons.search,
                    color: Colors.grey, size: 20),
                filled: true,
                fillColor: const Color(0xFFF5F5F5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),

          // Stats
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              children: [
                Expanded(
                  child: _StatCard(
                    value: '$total',
                    label: 'Étudiants Actifs',
                    icon: Icons.people_alt_outlined,
                    color: const Color(0xFF4A6CF7),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    value: '98%',
                    label: 'Présence Moyenne',
                    icon: Icons.bar_chart_rounded,
                    color: const Color(0xFF4CAF50),
                  ),
                ),
              ],
            ),
          ),

          // En-tête liste
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Liste de classe',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                GestureDetector(
                  onTap: _loadEtudiants,
                  child: const Text(
                    'Voir tout',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF4A6CF7),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Liste
          Expanded(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                        color: Color(0xFF4A6CF7)),
                  )
                : _filtered.isEmpty
                    ? const Center(
                        child: Text(
                          'Aucun étudiant trouvé',
                          style:
                              TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                        itemCount: _filtered.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final e = _filtered[index];
                          return _EtudiantCard(etudiant: e, index: index);
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

// ─── Carte étudiant ─────────────────────────────────────────────────────────
class _EtudiantCard extends StatelessWidget {
  final Map<String, dynamic> etudiant;
  final int index;

  const _EtudiantCard({required this.etudiant, required this.index});

  static const List<Color> _avatarColors = [
    Color(0xFF4A6CF7),
    Color(0xFF4CAF50),
    Color(0xFFFF9800),
    Color(0xFFE91E63),
    Color(0xFF9C27B0),
    Color(0xFF00BCD4),
    Color(0xFFFF5722),
    Color(0xFF607D8B),
  ];

  @override
  Widget build(BuildContext context) {
    final nom = etudiant['nom'] ?? '';
    final prenom = etudiant['prenom'] ?? '';
    final tel = etudiant['telephone'] ?? '';
    final email = etudiant['email'] ?? '';
    final initiale =
        prenom.isNotEmpty ? prenom[0].toUpperCase() : '?';
    final color = _avatarColors[index % _avatarColors.length];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                initiale,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Infos
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$prenom $nom',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '$tel • $email',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Bouton message
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.chat_bubble_outline,
                size: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// ─── Carte statistique ───────────────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          const Spacer(),
          Icon(icon, color: color.withOpacity(0.3), size: 28),
        ],
      ),
    );
  }
}