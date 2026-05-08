class AppConstants {
  static const String appName = 'Cuadralo';
  static const String appScheme = 'cuadralo';
  static const String baseUrl = 'https://cuadralo.club';
  static const String apiUrl = 'https://api.cuadralo.club';
  static const String wsUrl = 'wss://api.cuadralo.club/ws';

  static const List<String> allowedRoutes = [
    '/login',
    '/register',
    '/forgot-password',
    '/reset-password',
    '/app',
    '/auth',
    '/oauth',
    '/callback',
  ];

  static const List<String> authRoutes = [
    '/login',
    '/register',
    '/forgot-password',
    '/reset-password',
  ];

  static const Duration wsReconnectDelay = Duration(seconds: 3);
  static const Duration wsPingInterval = Duration(seconds: 30);
  static const int wsMaxReconnectAttempts = 50;

  static const String androidNotificationChannelId = 'cuadralo_notifications';
  static const String androidNotificationChannelName = 'Notificaciones';
  static const String androidNotificationChannelDesc =
      'Notificaciones de Cuadralo';
}
