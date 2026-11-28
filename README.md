# abia

Application d'annonces locales : **vente, location et services**.

## État actuel

L'écran principal affiche les annonces renvoyées par le backend Laravel via `GET /api/listings` :
recherche textuelle, filtre par type (vente/location/services), pagination, pull-to-refresh,
affichage de la première image et gestion des erreurs réseau.

Les annonces créées depuis le mobile passeront en statut `pending` et seront visibles après
modération dans le dashboard `/admin` du backend.

## Configuration de l'API

Par défaut, le client pointe vers `http://10.0.2.2:8000/api` (émulateur Android).
Sur un appareil physique, utilisez l'IP de la machine qui héberge le backend :

```bash
flutter run --dart-define=ABIA_API_BASE_URL=http://192.168.1.10:8000/api
```

Sur le simulateur iOS, `http://localhost:8000/api` fonctionne également.
Les URLs d'images renvoyées par l'API utilisent l'hôte de la requête, donc elles suivent
automatiquement cette configuration.

## Structure du code

```
lib/
├── main.dart                         # point d'entrée
├── app.dart                          # MaterialApp et thème global
├── core/
│   ├── network/
│   │   ├── api_config.dart           # URL de base (dart-define)
│   │   └── api_client.dart           # HTTP, JSON, token Bearer
│   └── theme/app_theme.dart          # palette et thème Material 3
└── features/
    └── listings/
        ├── data/listings_api.dart    # accès à GET /api/listings
        ├── domain/                   # modèles : Listing, ListingCategory
        └── presentation/             # écran et widgets de la feature
```

## Commandes utiles

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```

## Authentification

Google et Facebook uniquement. Le token natif est vérifié côté serveur via
`POST /api/auth/social`, puis un token Sanctum est retourné. Aucun secret OAuth et aucun
SMS ne sont embarqués dans l'application.

## Identifiants

- Package Dart : `abia`
- Android : `com.example.abia` (à remplacer avant publication)
- iOS : `com.example.abia` (à remplacer avant publication)
