import 'package:flutter/material.dart';
import 'pages/disease_helper.dart';
import 'pages/farm_manager.dart';
import 'pages/finance_access.dart';
import 'pages/marketplace.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgriHelper',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AgriHelper')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Bienvenue Agriculteur!", 
                 style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DiseaseHelperPage()),
                );
              }, 
              child: const Text("Assistant Maladies")),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FarmManagerPage()),
                );
              }, 
              child: const Text("Gestion Exploitation")),
            // Ajoute les 2 autres boutons de la même manière
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FinanceAccessPage()),
            );
            }, 
            child: const Text("Accès Financier")),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MarketplacePage()),
            );
            }, 
            child: const Text("Marché Agricole")),
          ],
        ),
      ),
    );
  }
}