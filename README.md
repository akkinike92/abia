# abia

Application d'annonces locales : **vente, location et services**.

## État actuel

Premier écran fonctionnel : liste d'annonces avec recherche textuelle et filtre par catégorie. Les annonces affichées sont des données de démonstration (`lib/features/listings/data/sample_listings.dart`).

## Structure du code

```
lib/
├── main.dart                     # point d'entrée
├── app.dart                      # MaterialApp et thème global
├── core/
│   └── theme/app_theme.dart      # palette et thème Material 3
└── features/
    └── listings/
        ├── data/                 # sources de données (actuellement fictives)
        ├── domain/               # modèles : Listing, ListingCategory
        └── presentation/         # écran et widgets de la feature
```

## Commandes utiles

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```

## Identifiants

- Package Dart : `abia`
- Android : `com.example.abia` (à remplacer avant publication)
- iOS : `com.example.abia` (à remplacer avant publication)
