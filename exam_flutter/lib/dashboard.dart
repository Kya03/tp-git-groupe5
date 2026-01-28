import 'package:flutter/material.dart';

import 'equipment_list.dart';


class Dashboard extends StatelessWidget {
   Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tableau de bord"), backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _statCard("Horaire du jour", "10:00 - 20:00"),
            _statCard("Equipement et maintenance", "5"),
            _statCard("Nombre d'abonnés", "30"),
            const Spacer(),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, minimumSize: const Size(double.infinity, 60)),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const EquipmentListPage())),
              icon: const Icon(Icons.settings),
              label: const Text("Gestion des équipements"),
            )
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, String value) => Card(
    color: Colors.white10,
    margin: const EdgeInsets.only(bottom: 15),
    child: ListTile(title: Text(title), subtitle: Text(value, style:  TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
  );
}