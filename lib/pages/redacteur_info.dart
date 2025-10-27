import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'modifier_redacteur.dart';
import 'supprimer_redacteur.dart';

class RedacteurInfoPage extends StatelessWidget {
  const RedacteurInfoPage({super.key});

  // Référence Firestore pour la collection "redacteurs"
  CollectionReference get redacteursRef =>
      FirebaseFirestore.instance.collection('redacteurs');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informations des rédacteurs', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.pink,
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: redacteursRef.snapshots(),
        builder: (context, snapshot) {
          // 🔸 Cas d’erreur
          if (snapshot.hasError) {
            return const Center(
              child: Text('Une erreur est survenue lors du chargement.'),
            );
          }

          // 🔸 Cas de chargement
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 🔸 Cas où aucune donnée n’est trouvée
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Aucun rédacteur trouvé.'));
          }

          // 🔸 Liste des rédacteurs
          final redacteurs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: redacteurs.length,
            itemBuilder: (context, index) {
              final doc = redacteurs[index];

              return Card(
                margin: const EdgeInsets.all(8),
                elevation: 3,
                child: ListTile(
                  title: Text(
                    doc['nom'] ?? 'Nom inconnu',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    doc['specialite'] ?? 'Spécialité non renseignée',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        tooltip: 'Modifier le rédacteur',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ModifierRedacteurPage(doc: doc),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        tooltip: 'Supprimer le rédacteur',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  SupprimerRedacteurPage(doc: doc),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
