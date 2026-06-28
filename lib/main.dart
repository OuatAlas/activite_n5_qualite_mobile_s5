import 'package:flutter/material.dart';

void main() {
  runApp(const MonApplication());
}

/// Modèle simple représentant un étudiant et sa moyenne.
class Etudiant {
  final String nom;
  final double moyenne;

  const Etudiant({required this.nom, required this.moyenne});
}

/// Calcule la moyenne d'une liste d'étudiants.
///
/// Cette fonction est volontairement isolée du widget pour pouvoir être
/// testée unitairement, sans avoir besoin de monter une interface.
///
/// Erreurs corrigées par rapport à la version d'origine :
/// - `total` n'est plus redéclaré (avec `var total = 0`) à chaque itération
///   de la boucle, ce qui empêchait toute accumulation.
/// - Suppression du cast incorrect `as int` sur `etudiant.moyenne`, qui
///   provoquait une exception à l'exécution (un double ne peut pas être
///   casté directement en int) et faisait perdre les décimales.
/// - Le total reste un `double` du début à la fin du calcul.
double calculateMoyenne(List<Etudiant> etudiants) {
  if (etudiants.isEmpty) {
    return 0.0;
  }
  double total = 0.0;
  for (final etudiant in etudiants) {
    total += etudiant.moyenne;
  }
  return total / etudiants.length;
}

/// Widget racine de l'application.
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Qualité Mobile S5',
      debugShowCheckedModeBanner: false,
      home: const PageAccueil(),
      routes: {
        '/details': (context) => const DetailPage(),
      },
    );
  }
}

/// Page d'accueil : liste des étudiants + bouton de calcul de moyenne.
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  // Liste statique des étudiants utilisée par l'activité.
  static const List<Etudiant> etudiants = [
    Etudiant(nom: 'Alice', moyenne: 17.25),
    Etudiant(nom: 'Bob', moyenne: 16.5),
    Etudiant(nom: 'Charlie', moyenne: 11.75),
    Etudiant(nom: 'David', moyenne: 12.75),
    Etudiant(nom: 'Eve', moyenne: 13.5),
  ];

  void _afficherMoyenne(BuildContext context) {
    final average = calculateMoyenne(etudiants);
    moyenneAlertDialog(context, average);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des étudiants'),
      ),
      // Correction : Padding ne peut contenir qu'un seul enfant et ne possède
      // pas les propriétés mainAxisAlignment / crossAxisAlignment / children.
      // Un widget Column est nécessaire pour organiser les enfants.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'Liste des étudiants et de leurs moyennes :',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: etudiants.length,
                itemBuilder: (context, index) {
                  final etudiant = etudiants[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: ListTile(
                      title: Text('Nom: ${etudiant.nom}'),
                      subtitle: Text('Moyenne : ${etudiant.moyenne}'),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/details',
                          arguments: etudiant,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              // Correction : remplacement du guillemet typographique ’
              // par un guillemet droit ' pour fermer correctement la chaîne.
              onPressed: () => _afficherMoyenne(context),
              child: const Text('Calculer la moyenne de la classe'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Affiche une boîte de dialogue présentant la moyenne calculée.
void moyenneAlertDialog(BuildContext context, double average) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Moyenne des étudiants'),
        content: Text('La moyenne des étudiants est : $average'),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('OK'),
          ),
        ],
      );
    },
  );
}

/// Page de détail d'un étudiant sélectionné dans la liste.
class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final etudiant = ModalRoute.of(context)!.settings.arguments as Etudiant;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Détails de l'étudiant"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              "Nom de l'étudiant : ${etudiant.nom}",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Moyenne : ${etudiant.moyenne}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
