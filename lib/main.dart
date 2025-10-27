import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// import des pages
import 'pages/accueil.dart';
import 'pages/redacteur_info.dart';
import 'pages/ajout_redacteur.dart';
import 'pages/supprimer_redacteur.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      home: const PageAccueil(),

      // ✅ Les routes doivent être à l’intérieur du MaterialApp
      routes: {
        '/accueil': (context) => const PageAccueil(),
        '/redacteur_info': (context) => const RedacteurInfoPage(),
        '/ajout_redacteur': (context) => const AjouterRedacteurPage(),

      },
    );
  }
}
