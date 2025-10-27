import 'package:flutter/material.dart';
import 'ajout_redacteur.dart';
import 'redacteur_info.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
            "Magazine Infos",
         style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true, //titre centré
        backgroundColor: Colors.pink, // couleur rose
      ),
        // drawer latéral
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.pinkAccent),
              child: Text(
                "Menu de Navigation",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add, color: Colors.black),
              title: const Text('Ajouter un rédacteur'),
              onTap: () {
                Navigator.pushNamed(context, '/ajout_redacteur');
              },
            ),
            ListTile(
              leading: const Icon(Icons.info, color: Colors.black),
              title: const Text('Informations des rédacteurs'),
              onTap: () {
                Navigator.pushNamed(context, '/redacteur_info');
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: const [
            //image de couverture principale
            Image(
             image: AssetImage("assets/images/image1.jpg"),
                width: double.infinity,
                height:220,
                fit: BoxFit.cover,
            ),
            SizedBox(height: 15),
            PartieTitre(),
            SizedBox(height: 12),
            PartieTexte(),
            SizedBox(height: 12),
            PartieIcone(),
            SizedBox(height: 12),
            PartieRubrique(),
            SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
// classe PartieTitre
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // toute la largeur
      padding: const EdgeInsets.all(20), //marge interieure
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Bienvenue au Magazine Infos",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black, //couleur du texte
            ),
          ),
          SizedBox(height: 10), //espace entre les deux titres
          Text(
            "Votre magazine numérique votre source d'inspiration",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500, // poids intermeediaire
                color: Colors.redAccent
            ),
          ),
        ],
      ),
    );
  }
}
// classe PartieTexte
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: const Text(
        "Votre magazine numérique,votre source d'inspiration./n"
        "Magawine Infos est plus qu'un simple magazine d'information."
        "C'est votre fenêtre ouverte sur le monde, une source essentielle"
        "de connaissances et d'actualités inspirantes.",
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal, // poids normal pour un paragraphe
          color: Colors.black87,
          height: 1.5,
        ),
      ),
    );
  }
}
//classe PartieIcone
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding (
        padding: const EdgeInsets.only(bottom: 10), // marge interieure en bas
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // action téléphone
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.phone,
                  color: Colors.pink,
                  size: 30,
                ),
                const SizedBox(height: 8.5),
                const Text(
                  "TEL",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
              ],
            ),
            //action email
            Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(
                  Icons.email,
                  color: Colors.pink,
                  size: 30,
                ),
                SizedBox(height: 8.5),
                Text(
                  "EMAIL",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
              ],
            ),
            // action partage
            Column (
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(
                  Icons.share,
                  color: Colors.pink,
                  size: 30,
                ),
                SizedBox(height: 8.5),
                Text(
                  "PARTAGE",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
              ],
            ),
          ],
        )
    );
  }
}
// classe PartieRubrique
class PartieRubrique extends StatelessWidget {
  const PartieRubrique ({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),   //marge au tour
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly, //espace équilibré
        children: [
          //première image
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              "assets/images/image2.jpg",
              width: 150,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width:20),
          // deuxième image
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              "assets/images/image3.jpg",
              width: 150,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}


