class AppConstants {
  static const String appName = 'AgroGuard Nigeria';
  static const String appVersion = '1.0.0';

  // API endpoints (mock)
  static const String baseUrl = 'https://api.agroguard.ng';
  static const String weatherEndpoint = '/weather';
  static const String forecastEndpoint = '/forecast';

  // Storage keys
  static const String userKey = 'current_user';
  static const String tokenKey = 'auth_token';

  // Nigerian locations
  static const List<String> nigerianStates = [
    'Abia',
    'Adamawa',
    'Akwa-Ibom',
    'Calabar',
    'Lagos',
    'Kano',
    'Rivers',
    'Oyo',
    'Kaduna',
    'Ogun',
    'Katsina',
    'Borno',
    'Delta',
    'Imo',
    'Enugu',
    'Anambra',
    'Edo',
    'Plateau',
    'Benue',
    'Niger',
    'Abuja',
  ];
}