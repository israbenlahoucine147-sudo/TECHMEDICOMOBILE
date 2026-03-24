import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';

class ClinicsPage extends StatefulWidget {
  const ClinicsPage({super.key});

  @override
  State<ClinicsPage> createState() => _ClinicsPageState();
}

class _ClinicsPageState extends State<ClinicsPage> {
  // Mock data representing your PHP Seeder structure
  final List<Map<String, String>> allClinics = [
    {'nom': 'Hôpital Privé Casablanca Ain Sebaâ (Akdital)', 'ville': 'Casablanca', 'adresse': 'Lot. Al Azhar, Ain Sebaâ', 'tel': '05226-55000'},
    {'nom': 'Clinique Al Matar', 'ville': 'Nador', 'adresse': 'Quartier Al Matar, Nador', 'tel': '05333-36600'},
    {'nom': 'Polyclinique du Rif', 'ville': 'Nador', 'adresse': 'Route d\'Oujda, Nador', 'tel': '05336-06060'},
    {'nom': 'Hôpital Privé de Rabat (Akdital)', 'ville': 'Rabat', 'adresse': 'Avenue l\'Arganier, Souissi', 'tel': '05380-00000'},
    {'nom': 'Clinique Agdal', 'ville': 'Rabat', 'adresse': '6 Place Ibn Al Qayyim, Agdal', 'tel': '05376-74545'},
    {'nom': 'Clinique Internationale de Marrakech', 'ville': 'Marrakech', 'adresse': 'Route de Guéliz', 'tel': '05243-69500'},
    // Add more from your seeder list here...
  ];

  String selectedCity = "Toutes";
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    // Filter logic based on City and Search Text
    final filteredClinics = allClinics.where((clinic) {
      bool matchesCity = selectedCity == "Toutes" || clinic['ville'] == selectedCity;
      bool matchesSearch = clinic['nom']!.toLowerCase().contains(searchQuery.toLowerCase()) || 
                           clinic['adresse']!.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCity && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        title: Text("Réseau TechMedico", 
          style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold, color: const Color(0xFF1A3A5A))),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildCityFilters(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                const Icon(LucideIcons.list, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Text("${filteredClinics.length} Établissements trouvés", 
                  style: const TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: filteredClinics.length,
              itemBuilder: (context, index) {
                final clinic = filteredClinics[index];
                return _clinicCard(clinic);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(15),
      color: Colors.white,
      child: TextField(
        onChanged: (val) => setState(() => searchQuery = val),
        decoration: InputDecoration(
          hintText: "Rechercher une clinique...",
          prefixIcon: const Icon(LucideIcons.search, size: 20, color: Color(0xFF1A3A5A)),
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  Widget _buildCityFilters() {
    final cities = ["Toutes", "Casablanca", "Rabat", "Marrakech", "Nador", "Agadir", "Fès", "Tanger"];
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 15),
        itemCount: cities.length,
        itemBuilder: (context, index) {
          bool isSelected = selectedCity == cities[index];
          return GestureDetector(
            onTap: () => setState(() => selectedCity = cities[index]),
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFC5A059) : Colors.white,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade300),
              ),
              alignment: Alignment.center,
              child: Text(cities[index],
                style: TextStyle(color: isSelected ? Colors.white : Colors.black87, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          );
        },
      ),
    );
  }

  Widget _clinicCard(Map<String, String> clinic) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: const Color(0xFF1A3A5A).withOpacity(0.05), borderRadius: BorderRadius.circular(10)),
                child: const Icon(LucideIcons.building2, color: Color(0xFF1A3A5A), size: 24),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(clinic['nom']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1A3A5A))),
                    const SizedBox(height: 4),
                    Text(clinic['ville']!, style: const TextStyle(color: Color(0xFFC5A059), fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),
          Row(
            children: [
              const Icon(LucideIcons.mapPin, size: 14, color: Colors.grey),
              const SizedBox(width: 8),
              Expanded(child: Text(clinic['adresse']!, style: const TextStyle(color: Colors.black54, fontSize: 13))),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(LucideIcons.phone, size: 14, color: Colors.green),
                  const SizedBox(width: 8),
                  Text(clinic['tel']!, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w500, fontSize: 13)),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () {
                  // Action for booking / details
                },
                icon: const Icon(LucideIcons.calendarCheck, size: 14, color: Colors.white),
                label: const Text("RDV", style: TextStyle(color: Colors.white, fontSize: 12)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A3A5A),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}