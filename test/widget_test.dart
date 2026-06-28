import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qualite_mobile_s5/main.dart';

void main() {
  group('PageAccueil - tests de widgets', () {
    testWidgets('Affiche le titre "Liste des étudiants"',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      expect(find.text('Liste des étudiants'), findsOneWidget);
    });

    testWidgets('La liste contient bien les noms attendus',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      expect(find.text('Nom: Alice'), findsOneWidget);
      expect(find.text('Nom: Bob'), findsOneWidget);
      expect(find.text('Nom: Charlie'), findsOneWidget);
      expect(find.text('Nom: David'), findsOneWidget);
      expect(find.text('Nom: Eve'), findsOneWidget);
    });

    testWidgets('Affiche les moyennes de chaque étudiant',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      expect(find.text('Moyenne : 17.25'), findsOneWidget);
      expect(find.text('Moyenne : 16.5'), findsOneWidget);
    });

    testWidgets(
        'Le bouton "Calculer la moyenne de la classe" affiche une boîte '
        'de dialogue avec le résultat attendu',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      // Le bouton doit être présent et avec le bon texte
      // (vérifie au passage la correction du guillemet typographique).
      final bouton = find.widgetWithText(
        ElevatedButton,
        'Calculer la moyenne de la classe',
      );
      expect(bouton, findsOneWidget);

      // Avant le clic : aucune boîte de dialogue ne doit être visible.
      expect(find.byType(AlertDialog), findsNothing);

      await tester.tap(bouton);
      await tester.pumpAndSettle();

      // Après le clic : la boîte de dialogue doit apparaître avec le bon
      // titre et le bon résultat (14.35 pour les 5 étudiants par défaut).
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Moyenne des étudiants'), findsOneWidget);
      expect(
        find.text('La moyenne des étudiants est : 14.35'),
        findsOneWidget,
      );
    });

    testWidgets('La boîte de dialogue se ferme via le bouton OK',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      await tester.tap(find.widgetWithText(
        ElevatedButton,
        'Calculer la moyenne de la classe',
      ));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
    });
  });
}
