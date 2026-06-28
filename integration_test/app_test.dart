import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:qualite_mobile_s5/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Scénario d\'intégration complet', () {
    testWidgets(
        'Clic sur un étudiant -> ouverture de DetailPage -> retour -> '
        'clic sur le bouton de calcul de moyenne',
        (WidgetTester tester) async {
      // 1. Lancement de l'application.
      await tester.pumpWidget(const MonApplication());
      await tester.pumpAndSettle();

      expect(find.text('Liste des étudiants'), findsOneWidget);

      // 2. Appui sur l'étudiant "Alice" dans la liste.
      await tester.tap(find.text('Nom: Alice'));
      await tester.pumpAndSettle();

      // 3. Vérification que la page de détails s'est bien ouverte et
      // affiche les informations du bon étudiant.
      expect(find.text("Détails de l'étudiant"), findsOneWidget);
      expect(find.text("Nom de l'étudiant : Alice"), findsOneWidget);
      expect(find.text('Moyenne : 17.25'), findsOneWidget);

      // 4. Retour à la page précédente.
      await tester.pageBack();
      await tester.pumpAndSettle();

      expect(find.text('Liste des étudiants'), findsOneWidget);

      // 5. Test du bouton de calcul de moyenne après le retour, pour
      // vérifier que l'état de l'application reste cohérent.
      await tester.tap(find.widgetWithText(
        ElevatedButton,
        'Calculer la moyenne de la classe',
      ));
      await tester.pumpAndSettle();

      expect(
        find.text('La moyenne des étudiants est : 14.35'),
        findsOneWidget,
      );
    });
  });
}
