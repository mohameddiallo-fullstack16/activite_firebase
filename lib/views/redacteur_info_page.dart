import 'package:cloud_firestore/cloud_firestore.dart' show QuerySnapshot;
import 'package:material_ui/material_ui.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import 'modifier_redacteur_page.dart';
import 'supprimer_redacteur_page.dart';

class RedacteurInfoPage extends StatelessWidget {
  final RedacteurController controller;

  const RedacteurInfoPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informations des Rédacteurs')),
      body: StreamBuilder<QuerySnapshot>(
        stream: controller.redacteursStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Aucun rédacteur trouvé.'));
          }

          final redacteurs = snapshot.data!.docs
              .map((doc) => Redacteur.fromFirestore(doc))
              .toList();

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: redacteurs.length,
            itemBuilder: (context, index) =>
                _carteRedacteur(context, redacteurs[index]),
          );
        },
      ),
    );
  }

  Widget _carteRedacteur(BuildContext context, Redacteur redacteur) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.blue,
          child: Icon(Icons.person, color: Colors.white),
        ),
        title: Text(
          redacteur.nom,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(redacteur.specialite),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.orange),
              tooltip: 'Modifier',
              onPressed: () => _ouvrir(
                context,
                ModifierRedacteurPage(
                  redacteur: redacteur,
                  controller: controller,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              tooltip: 'Supprimer',
              onPressed: () => _ouvrir(
                context,
                SupprimerRedacteurPage(
                  redacteur: redacteur,
                  controller: controller,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _ouvrir(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }
}