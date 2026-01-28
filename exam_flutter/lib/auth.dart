import 'package:exam_flutter/dashboard.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Icon(Icons.fitness_center, size: 80, color: Colors.orange),
               Text("GymManager", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
               SizedBox(height: 50),
               Text("Connexion", style: TextStyle(fontSize: 22)),
               SizedBox(height: 30),
              TextFormField(
                decoration: _inputStyle("Email"),
                validator: (v) => v!.contains('@') ? null : "Email invalide",
              ),
              const SizedBox(height: 15),
              TextFormField(
                obscureText: true,
                decoration: _inputStyle("Mot de passe"),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) =>  Dashboard())),
                child: const Text("Se connecter", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputStyle(String label) => InputDecoration(
    labelText: label,
    filled: true,
    fillColor: Colors.white10,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
  );
}