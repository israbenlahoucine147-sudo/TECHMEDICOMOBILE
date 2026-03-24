import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'screens/clinics_page.dart';

void main() => runApp(const TechMedicoApp());

class TechMedicoApp extends StatelessWidget {
  const TechMedicoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechMedico Maroc',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF1A3A5A),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A3A5A)),
      ),
      home: const MainNavigation(),
    );
  }
}

// --- MAIN NAVIGATION HOLDER ---
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final ScrollController _scrollController = ScrollController();

  // Function to switch to the Login/Compte tab
  void _goToLogin() {
    setState(() {
      _currentIndex = 3; // Index 3 is the LoginPage
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      // Pass the _goToLogin function to the FrontPage
      FrontPage(controller: _scrollController, onStart: _goToLogin), 
      const ClinicsPage(),
      const Center(child: Text("Page Recherche (En développement)")),
      const LoginPage(),
    ];

    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        selectedItemColor: const Color(0xFF1A3A5A),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(LucideIcons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(LucideIcons.building), label: 'Réseau'),
          BottomNavigationBarItem(icon: Icon(LucideIcons.search), label: 'Explorer'),
          BottomNavigationBarItem(icon: Icon(LucideIcons.user), label: 'Compte'),
        ],
      ),
    );
  }
}

// --- FRONT PAGE / HOME SECTION ---
class FrontPage extends StatelessWidget {
  final ScrollController controller;
  final VoidCallback onStart; // This is now linked to the login redirect

  const FrontPage({super.key, required this.controller, required this.onStart});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: controller,
      child: Column(
        children: [
          _buildHero(),
          _buildSearchSection(),
          _buildExpertiseSection(),
          _buildDetailedVision(),
          _buildNationalCounter(),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return Container(
      height: 500,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF1A3A5A),
        image: DecorationImage(
          image: NetworkImage('https://images.pexels.com/photos/305565/pexels-photo-305565.jpeg'),
          fit: BoxFit.cover, 
          opacity: 0.3,
        ),
      ),
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("EXCELLENCE MAROC", 
            style: TextStyle(color: Color(0xFFC5A059), letterSpacing: 4, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text("Santé Digitale\nHaute Performance.", 
            style: GoogleFonts.playfairDisplay(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold, height: 1.1)),
          const SizedBox(height: 20),
          const Text("Accédez aux meilleurs plateaux techniques du Royaume en un clic.", 
            style: TextStyle(color: Colors.white70, fontSize: 16)),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: onStart, // Clicking this now triggers _goToLogin in MainNavigation
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFC5A059), 
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18)
            ),
            child: const Text("RÉSERVER MAINTENANT", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // ... (Keep the rest of your _buildSearchSection, _buildExpertiseSection, etc. from the previous code)

  Widget _buildSearchSection() {
    return Transform.translate(
      offset: const Offset(0, -50),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 30)],
        ),
        child: Column(
          children: [
            _searchInput(LucideIcons.mapPin, "Votre Ville (ex: Casablanca, Nador...)"),
            const Divider(height: 30),
            _searchInput(LucideIcons.search, "Médecin, Clinique ou Examen"),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onStart, // Redirect search button to login too
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A3A5A), 
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                ),
                child: const Text("LANCER LA RECHERCHE", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _searchInput(IconData icon, String hint) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFFC5A059), size: 20),
        const SizedBox(width: 15),
        Expanded(child: TextField(decoration: InputDecoration(hintText: hint, border: InputBorder.none, hintStyle: const TextStyle(fontSize: 14)))),
      ],
    );
  }

  Widget _buildExpertiseSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        children: [
          Text("Expertise Médicale", style: GoogleFonts.playfairDisplay(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 25),
          GridView.count(
            shrinkWrap: true, 
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2, 
            mainAxisSpacing: 15, 
            crossAxisSpacing: 15,
            children: const [
              _ExpertTile(icon: LucideIcons.heart, title: "Cardiologie", desc: "Soins intensifs"),
              _ExpertTile(icon: LucideIcons.scan, title: "Imagerie", desc: "IRM & Scanner"),
              _ExpertTile(icon: LucideIcons.zap, title: "Urgences", desc: "Disponible 24/7"),
              _ExpertTile(icon: LucideIcons.video, title: "Télé-soins", desc: "Suivi à distance"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailedVision() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 25),
      decoration: BoxDecoration(color: const Color(0xFF1A3A5A).withOpacity(0.03)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("NOTRE ENGAGEMENT", 
            style: TextStyle(color: Color(0xFFC5A059), fontWeight: FontWeight.bold, letterSpacing: 2)),
          const SizedBox(height: 10),
          Text("Redéfinir le parcours de soins au Maroc", 
            style: GoogleFonts.playfairDisplay(fontSize: 30, fontWeight: FontWeight.bold, height: 1.2)),
          const SizedBox(height: 30),
          _visionCard(LucideIcons.fingerprint, "100% Sécurisé", "Vos données médicales sont cryptées et stockées localement."),
          _visionCard(LucideIcons.cpu, "Plateau Technique IoT", "Équipements connectés pour informer en temps réel."),
          _visionCard(LucideIcons.users, "Approche Humaine", "Plus de 450 spécialistes engagés."),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network("https://images.pexels.com/photos/3825586/pexels-photo-3825586.jpeg", height: 200, width: double.infinity, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }

  Widget _visionCard(IconData icon, String title, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: const Color(0xFFC5A059), size: 24),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1A3A5A))),
                Text(text, style: const TextStyle(color: Colors.black54, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNationalCounter() {
    return Container(
      color: const Color(0xFF1A3A5A),
      padding: const EdgeInsets.all(40),
      child: Wrap(
        runSpacing: 30,
        alignment: WrapAlignment.center,
        children: [
          _statCircle("450+", "Experts"),
          _statCircle("25", "Cliniques"),
          _statCircle("15", "Villes"),
          _statCircle("2.5k", "Patients"),
        ],
      ),
    );
  }

  Widget _statCircle(String val, String label) {
    return SizedBox(
      width: 150,
      child: Column(
        children: [
          Text(val, style: const TextStyle(color: Color(0xFFC5A059), fontSize: 35, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 2)),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(50),
      child: Column(
        children: [
          const Text("TECHMEDICO MAROC", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const Text("PFE EST Nador - Promotion 2026", style: TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 30),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(LucideIcons.facebook), SizedBox(width: 30),
              Icon(LucideIcons.linkedin), SizedBox(width: 30),
              Icon(LucideIcons.mail),
            ],
          )
        ],
      ),
    );
  }
}

// --- LOGIN PAGE ---
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(35.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 80),
            Text("Connexion", 
              style: GoogleFonts.playfairDisplay(fontSize: 42, fontWeight: FontWeight.bold, color: const Color(0xFF1A3A5A))),
            const Text("Gérez vos rendez-vous en toute sécurité."),
            const SizedBox(height: 40),
            const TextField(decoration: InputDecoration(labelText: "Email", prefixIcon: Icon(LucideIcons.mail))),
            const SizedBox(height: 20),
            const TextField(obscureText: true, decoration: InputDecoration(labelText: "Mot de passe", prefixIcon: Icon(LucideIcons.lock))),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A3A5A), 
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                ),
                onPressed: () {},
                child: const Text("SE CONNECTER", style: TextStyle(color: Colors.white)),
              ),
            ),
            Center(
              child: TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const RegisterPage())),
                child: const Text("Pas encore de compte ? S'inscrire", style: TextStyle(color: Color(0xFFC5A059))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- REGISTER PAGE ---
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String selectedRole = 'patient';
  String selectedAssurance = 'Aucune';
  String? selectedSpecialite;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(title: const Text("Création de Compte")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWarningBox(),
            const SizedBox(height: 30),
            const TextField(decoration: InputDecoration(labelText: "NOM COMPLET")),
            const SizedBox(height: 15),
            const TextField(decoration: InputDecoration(labelText: "CNE / CIN")),
            const SizedBox(height: 15),
            const TextField(decoration: InputDecoration(labelText: "TÉLÉPHONE")),
            const SizedBox(height: 15),
            const TextField(decoration: InputDecoration(labelText: "EMAIL")),
            const SizedBox(height: 25),

            const Text("TYPE DE COMPTE", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
            DropdownButtonFormField<String>(
              value: selectedRole,
              items: const [
                DropdownMenuItem(value: 'patient', child: Text("Patient")),
                DropdownMenuItem(value: 'medecin', child: Text("Médecin")),
              ],
              onChanged: (val) => setState(() => selectedRole = val!),
            ),
            
            const SizedBox(height: 20),

            if (selectedRole == 'patient') ...[
              const Text("ASSURANCE MÉDICALE", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              DropdownButtonFormField<String>(
                value: selectedAssurance,
                items: ['Aucune', 'CNSS', 'CNOPS', 'AMO'].map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(),
                onChanged: (val) => setState(() => selectedAssurance = val!),
              ),
            ],

            if (selectedRole == 'medecin') ...[
              const Text("SPÉCIALITÉ MÉDICALE", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              DropdownButtonFormField<String>(
                hint: const Text("Sélectionnez votre spécialité"),
                items: ['Cardiologie', 'Neurologie', 'Chirurgie', 'Pédiatrie'].map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(),
                onChanged: (val) => setState(() => selectedSpecialite = val),
              ),
            ],

            const SizedBox(height: 25),
            const TextField(decoration: InputDecoration(labelText: "MOT DE PASSE"), obscureText: true),
            const SizedBox(height: 15),
            const TextField(decoration: InputDecoration(labelText: "CONFIRMER MOT DE PASSE"), obscureText: true),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A3A5A), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                onPressed: () {},
                child: const Text("S'INSCRIRE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildWarningBox() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.red.shade200)),
      child: const Row(children: [
        Icon(LucideIcons.alertTriangle, color: Colors.red, size: 20),
        SizedBox(width: 10),
        Expanded(child: Text("Attention : Les informations seront vérifiées par l'administration.", style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold))),
      ]),
    );
  }
}

// --- HELPER COMPONENTS ---
class _ExpertTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  const _ExpertTile({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.shade100)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: const Color(0xFFC5A059), size: 30),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(desc, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }
}