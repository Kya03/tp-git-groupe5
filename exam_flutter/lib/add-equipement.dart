import 'package:flutter/material.dart';

class AddEquipmentPage extends StatefulWidget {
  const AddEquipmentPage({super.key});

  @override
  State<AddEquipmentPage> createState() => _AddEquipmentPageState();
}

class _AddEquipmentPageState extends State<AddEquipmentPage> {
  // Définition des contrôleurs pour récupérer les textes
  final _nameController = TextEditingController();
  final _dateAchatController = TextEditingController();
  final _dateMainteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ajouter équipement"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context), // Retour à la liste
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Nom equipement"),
            const SizedBox(height: 8),
            TextField(
              controller: _nameController,
              decoration: _inputStyle("Saisir"),
            ),
             SizedBox(height: 20),
             Text("Date d'achat"),
             SizedBox(height: 8),
            TextField(
              controller: _dateAchatController,
              decoration: _inputStyle("Selectionner", icon: Icons.expand_more),
            ),
             SizedBox(height: 20),
             Text("Date Maintenance"),
             SizedBox(height: 8),
            TextField(
              controller: _dateMainteController,
              decoration: _inputStyle("Selectionner", icon: Icons.calendar_month),
            ),
             Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                
                Navigator.pop(context);
              },
              child: const Text("Enregistrer", style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
  InputDecoration _inputStyle(String hint, {IconData? icon}) => InputDecoration(
    hintText: hint,
    suffixIcon: icon != null ? Icon(icon, color: Colors.white60) : null,
    filled: true,
    fillColor: const Color(0xFF1A2C3B),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
  );
}