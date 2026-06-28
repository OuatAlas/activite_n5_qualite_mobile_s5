import 'package:flutter_test/flutter_test.dart';
import 'package:qualite_mobile_s5/main.dart';

void main() {
  group('calculateMoyenne - tests unitaires', () {
    test('Cas simple : deux étudiants (10 et 14) -> moyenne 12', () {
      final etudiants = [
        const Etudiant(nom: 'Test1', moyenne: 10.0),
        const Etudiant(nom: 'Test2', moyenne: 14.0),
      ];

      final resultat = calculateMoyenne(etudiants);

      expect(resultat, 12.0);
    });

    test('Cas varié : 5 étudiants avec décimales -> moyenne correcte', () {
      final etudiants = [
        const Etudiant(nom: 'Alice', moyenne: 17.25),
        const Etudiant(nom: 'Bob', moyenne: 16.5),
        const Etudiant(nom: 'Charlie', moyenne: 11.75),
        const Etudiant(nom: 'David', moyenne: 12.75),
        const Etudiant(nom: 'Eve', moyenne: 13.5),
      ];

      final resultat = calculateMoyenne(etudiants);

      // (17.25 + 16.5 + 11.75 + 12.75 + 13.5) / 5 = 71.75 / 5 = 14.35
      expect(resultat, closeTo(14.35, 0.0001));
    });

    test('Cas limite : un seul étudiant -> moyenne = sa propre note', () {
      final etudiants = [
        const Etudiant(nom: 'Solo', moyenne: 15.0),
      ];

      final resultat = calculateMoyenne(etudiants);

      expect(resultat, 15.0);
    });

    test('Cas limite : liste vide -> moyenne = 0.0 (pas d\'exception)', () {
      final etudiants = <Etudiant>[];

      final resultat = calculateMoyenne(etudiants);

      expect(resultat, 0.0);
    });

    test('Le résultat est bien un double (les décimales sont conservées)',
        () {
      final etudiants = [
        const Etudiant(nom: 'Test1', moyenne: 11.0),
        const Etudiant(nom: 'Test2', moyenne: 12.0),
      ];

      final resultat = calculateMoyenne(etudiants);

      // 11 et 12 sont entiers, mais le calcul doit rester en double
      // (11 + 12) / 2 = 11.5 -> si le bug du cast "as int" existait encore,
      // ce test resterait correct ici, mais pas pour des moyennes non
      // arrondies comme dans le test précédent (14.35).
      expect(resultat, 11.5);
      expect(resultat, isA<double>());
    });
  });
}
