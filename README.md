# Qualité Mobile S5 — Application Flutter corrigée

Application réalisée dans le cadre de l'Activité n°5 (Qualité Logicielle
Mobile : Tests, Débogage, Performance & Déploiement).

## Lancer l'application

```bash
flutter pub get
flutter run
```

## Lancer les tests

```bash
# Tests unitaires + tests de widgets
flutter test

# Test d'intégration (nécessite un émulateur ou un appareil connecté)
flutter test integration_test/app_test.dart
```

## Build release

```bash
flutter build apk --release
```

## Structure du projet

```
lib/
  main.dart                 -> Code de l'application corrigé
test/
  unit_test.dart             -> Tests unitaires (calculateMoyenne)
  widget_test.dart           -> Tests de widgets (PageAccueil, dialogue)
integration_test/
  app_test.dart               -> Scénario de navigation complet
```

Voir le rapport (`Rapport_Activite_5.docx`) pour le détail du diagnostic,
des corrections apportées, des observations DevTools et des pistes
d'optimisation et de sobriété numérique.
