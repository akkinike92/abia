/// Point d'entrée de l'API Abia.
///
/// Sur l'émulateur Android, `10.0.2.2` désigne la machine hôte.
/// Sur un appareil physique ou iOS, remplace par l'IP du serveur local
/// ou passe la valeur au build :
///
/// ```bash
/// flutter run --dart-define=ABIA_API_BASE_URL=http://192.168.1.10:8000/api
/// ```
class ApiConfig {
  const ApiConfig._();

  static const String baseUrl = String.fromEnvironment(
    'ABIA_API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8000/api',
  );
}
