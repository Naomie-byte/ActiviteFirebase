import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:activite_firebase/pages/redacteur_info.dart';

class AjouterRedacteurPage extends StatefulWidget {
  const AjouterRedacteurPage({super.key});

  @override
  State<AjouterRedacteurPage> createState() => _AjouterRedacteurPageState();
}

class _AjouterRedacteurPageState extends State<AjouterRedacteurPage> {
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _specialiteController = TextEditingController();
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  bool _loading = false;

  Future<void> ajouterRedacteur() async {
    final nom = _nomController.text.trim();
    final specialite = _specialiteController.text.trim();

    if (nom.isEmpty || specialite.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Veuillez entrer le nom et la spécialité."),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() => _loading = true);

    try {
      await firestore.collection('redacteurs').add({
        'nom': nom,
        'specialite': specialite,
        'date_ajout': FieldValue.serverTimestamp(),
      });

      // boîte de dialogue de succès
      if (context.mounted) {
        await showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)),
            title: const Text(
              "Succès",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: Text(
              "Le rédacteur \"$nom\" a été enregistré avec succès.",
              style: const TextStyle(fontSize: 16),
            ),
            actions: [
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                onPressed: () {
                  Navigator.pop(ctx); // fermer la boîte
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RedacteurInfoPage(),
                    ),
                  );
                },
                child: const Text(
                  "OK",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        await showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text("Erreur"),
            content: Text("Impossible d'ajouter le rédacteur : $e"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text(
                  "OK",
                  style: TextStyle(color: Colors.redAccent),
                ),
              ),
            ],
          ),
        );
      }
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ajout d'un rédacteur", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.pink,


      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Nom du rédacteur",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextFormField(
              controller: _nomController,
              decoration: const InputDecoration(hintText: 'Entrez le nom'),
            ),
            const SizedBox(height: 20),
            const Text(
              "Spécialité",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextFormField(
              controller: _specialiteController,
              decoration: const InputDecoration(
                hintText: "Ex: Mode, Culture, Santé, Sport...",
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: _loading ? null : ajouterRedacteur,
                icon: const Icon(Icons.add),
                label: _loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Ajouter un rédacteur'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 30, vertical: 16),

                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
