import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ModifierRedacteurPage extends StatefulWidget {
  final DocumentSnapshot doc;
  const ModifierRedacteurPage({super.key, required this.doc});

  @override
  _ModifierRedacteurPageState createState() => _ModifierRedacteurPageState();
}

class _ModifierRedacteurPageState extends State<ModifierRedacteurPage> {
  // Référence Firestore
  final CollectionReference redacteursRef =
  FirebaseFirestore.instance.collection('redacteurs');

  // Contrôleurs
  late TextEditingController _nomController;
  late TextEditingController _specialiteController;

  // Clé du formulaire
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // Initialiser les contrôleurs avec les valeurs actuelles
    _nomController = TextEditingController(text: widget.doc['nom']);
    _specialiteController =
        TextEditingController(text: widget.doc['specialite']);
  }

  // Méthode pour enregistrer les modifications
  Future<void> enregistrerModifications() async {
    if (_formKey.currentState!.validate()) {
      try {
        await redacteursRef.doc(widget.doc.id).update({
          'nom': _nomController.text.trim(),
          'specialite': _specialiteController.text.trim(),
        });

        // Afficher une boîte de dialogue de succès
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Succès'),
            content: const Text('Le rédacteur a été modifié avec succès !'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Ferme le dialog
                  Navigator.pop(context); // Retourne à la page précédente
                },
                child: const Text('OK'),
              ),
            ],
          ),
        );
      } catch (e) {
        // Si la mise à jour échoue
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Erreur'),
            content: Text('Une erreur est survenue : $e'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modifier un rédacteur'),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Champ nom
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                value!.isEmpty ? 'Veuillez entrer le nom' : null,
              ),
              const SizedBox(height: 16),

              // Champ spécialité
              TextFormField(
                controller: _specialiteController,
                decoration: const InputDecoration(
                  labelText: 'Spécialité',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                value!.isEmpty ? 'Veuillez entrer la spécialité' : null,
              ),
              const SizedBox(height: 24),

              // Bouton enregistrer
              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text('Enregistrer'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                onPressed: enregistrerModifications,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
