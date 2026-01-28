import 'package:exam_flutter/add-equipement.dart'; // Vérifiez que ce nom de fichier est correct
import 'package:flutter/material.dart';

class EquipmentListPage extends StatefulWidget {
  const EquipmentListPage({super.key});

  @override
  State<EquipmentListPage> createState() => _EquipmentListPageState();
}

class _EquipmentListPageState extends State<EquipmentListPage> {
  // Les informations exactes de votre image
  final List<Map<String, String>> equipments = [
    {"name": "Treadmill", "status": "Opérationnel", "date": "03 /03/2022"},
    {"name": "Treadmill", "status": "Maintenance", "date": "03 /03/2022"},
    {"name": "Treadmill", "status": "Opérationnel", "date": "03 /03/2022"},
    {"name": "Treadmill", "status": "Maintenance", "date": "03 /03/2022"},
    {"name": "Treadmill", "status": "Opérationnel", "date": "03 /03/2022"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xFF061621), 
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        
        leading: IconButton(
          icon:  Icon(Icons.arrow_back_ios, size: 20, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
        title: const Text(
          "Gestion des Equipement",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => const AddEquipmentPage()),
                );
              },
              child: const Text(
                "Ajouter un equipement",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          
         
          Expanded(
            child: ListView.builder(
              itemCount: equipments.length,
              itemBuilder: (context, index) {
                return _buildEquipmentCard(equipments[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _buildEquipmentCard(Map<String, String> item) {
    bool isOp = item['status'] == "Opérationnel";
    
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding:  EdgeInsets.all(20),
      decoration: BoxDecoration(
        color:  Color(0xFF11212D), 
        borderRadius: BorderRadius.circular(15),
        
        border: isOp ? Border.all(color: Colors.blue.withOpacity(0.5), width: 1.5) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item['name']!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isOp 
                      ? const Color(0xFF143038) 
                      : const Color(0xFF382020),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  item['status']!,
                  style: TextStyle(
                    color: isOp ? const Color(0xFF4CAF9E) : const Color(0xFFB96B6B),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 25), 
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Acheter  -${item['date']}",
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
              Text(
                "Entretient  -${item['date']}",
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }
}