import 'package:flutter/material.dart';

class DiseaseHelperPage extends StatefulWidget {
  const DiseaseHelperPage({super.key});

  @override
  State<DiseaseHelperPage> createState() => _DiseaseHelperPageState();
}

class _DiseaseHelperPageState extends State<DiseaseHelperPage> {
  String? _imagePath;
  String? _diagnosisResult;
  bool _isAnalyzing = false; // Nouvelle variable d'état

  Future<void> _takePhoto() async {
    setState(() {
      _imagePath = 'assets/mock_photo.jpeg'; // Nous créerons ce fichier après
      _diagnosisResult = null; // Réinitialise le diagnostic
    });
  }

  Future<void> _analyzeImage() async {
    setState(() {
      _isAnalyzing = true; // Active l'indicateur
      _diagnosisResult = null; // Réinitialise les résultats précédents
    });

    // Simulation d'analyse - remplacé par l'IA plus tard
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isAnalyzing = false; // Désactive l'indicateur
      _diagnosisResult = 'Mildiou de la pomme de terre\n\nTraitement: Appliquer du fongicide à base de cuivre (coût: 5 000 FCFA)';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Assistant Maladies')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '1. Prenez une photo de la plante malade:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              icon: const Icon(Icons.camera_alt),
              label: const Text('Prendre une photo'),
              onPressed: _takePhoto,
            ),
            const SizedBox(height: 20),
            
            if (_imagePath != null) ...[
              const Text(
                'Votre photo:',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 10),
              Container(
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: _imagePath!.startsWith('http')
                    ? Image.network(_imagePath!)
                    : Image.asset(_imagePath!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _isAnalyzing ? null : _analyzeImage,
                child: _isAnalyzing
                    ? const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                          SizedBox(width: 10),
                          Text('Analyse en cours...'),
                        ],
                      )
                    : const Text('Analyser la photo'),
              ),
            ],
            
            if (_diagnosisResult != null) ...[
              const SizedBox(height: 30),
              const Text(
                'Résultat du diagnostic:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green),
                ),
                child: Text(_diagnosisResult!),
              ),
              const SizedBox(height: 20),
              const Text(
                'Fiche technique:',
                style: TextStyle(fontSize: 16),
              ),
              OutlinedButton(
                onPressed: () {
                  // À implémenter: Ouvrir un PDF
                },
                child: const Text('Télécharger la fiche complète'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}