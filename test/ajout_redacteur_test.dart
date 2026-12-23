import 'package:activite_firebase/controllers/redacteur_controller.dart';
import 'package:activite_firebase/views/ajout_redacteur_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// Faux contrôleur : retient les ajouts sans contacter Firestore.
class FauxController extends Fake implements RedacteurController {
  final ajouts = <String>[];

  @override
  Future<void> ajouterRedacteur(String nom, String specialite) async {
    ajouts.add('$nom/$specialite');
  }
}

void main() {
  testWidgets('Le formulaire valide les champs avant ajout', (tester) async {
    final controller = FauxController();
    await tester.pumpWidget(
      MaterialApp(home: AjoutRedacteurPage(controller: controller)),
    );

    await tester.tap(find.text('Ajouter le rédacteur'));
    await tester.pumpAndSettle();
    expect(find.text('Ce champ est obligatoire'), findsNWidgets(2));
    expect(controller.ajouts, isEmpty);

    await tester.enterText(find.byType(TextFormField).first, '  Awa  ');
    await tester.enterText(find.byType(TextFormField).last, ' Sport ');
    await tester.tap(find.text('Ajouter le rédacteur'));
    await tester.pumpAndSettle();
    expect(controller.ajouts, ['Awa/Sport']);
    expect(find.text('Rédacteur ajouté avec succès !'), findsOneWidget);
  });
}