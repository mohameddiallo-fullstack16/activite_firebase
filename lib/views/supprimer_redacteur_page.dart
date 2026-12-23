import 'package:material_ui/material_ui.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';

class SupprimerRedacteurPage extends StatelessWidget {
  final Redacteur redacteur;
  final RedacteurController controller;

  const SupprimerRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });

  Future<void> _supprimerRedacteur(BuildContext context) async {
    try {
      await controller.supprimerRedacteur(redacteur.id);
      if (!context.mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Suppression réussie'),
          content: Text('Le rédacteur "${redacteur.nom}" a été supprimé.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      if (context.mounted) Navigator.pop(context);
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la suppression : $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supprimer le Rédacteur'),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: Colors.red,
                size: 64,
              ),
              const SizedBox(height: 16),
              Text(
                'Voulez-vous vraiment supprimer le rédacteur '
                '"${redacteur.nom}" ?',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 8),
              Text('Spécialité : ${redacteur.specialite}'),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 48),
                ),
                onPressed: () => _supprimerRedacteur(context),
                icon: const Icon(Icons.delete),
                label: const Text('Supprimer le rédacteur'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Annuler'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}