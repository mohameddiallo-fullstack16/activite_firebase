import 'package:activite_firebase/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets("L'accueil s'affiche et le menu s'ouvre", (tester) async {
    await tester.pumpWidget(const MonApplication());
    expect(find.text('Bienvenue au Magazine Infos'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(find.text('Ajouter un Rédacteur'), findsOneWidget);
    expect(find.text('Informations des Rédacteurs'), findsOneWidget);
  });
}
