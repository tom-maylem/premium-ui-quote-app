class AppConstants {
  static const String appName = 'Citations';

  // Categories
  static const List<String> categories = [
    'Amour',
    'Sagesse',
    'Force',
    'Anniversaire',
    'Voeux',
    'Communauté mondiale',
  ];

  // Sample quotes for UI demonstration
  static const List<Map<String, String?>> sampleQuotes = [
    {
      'text':
          'Parfois il faut oublie ce que tu ressent et penser a ce que tu mérite',
      'author': 'Djandjou🌸',
      'category': 'Sagesse',
      'country': 'Partout',
    },
    {
      'text': 'Tu',
      'author': 'Abass',
      'category': 'Sagesse',
      'country': 'Moi meme je ne sais pas',
    },
    {
      'text':
          'L\'amour est la seule force capable de transformer un ennemi en ami',
      'author': 'albert einstein',
      'category': 'Force',
      'country': 'Allemagne',
    },
    {
      'text': 'it always seems impossible until it\'s done',
      'author': 'nelson mandela',
      'category': 'Force',
      'country': 'Afrique du Sud',
    },
    {
      'text':
          'L\'amour est la seule force capable de transformer un ennemi en ami',
      'author': 'martin luther king jr',
      'category': 'Amour',
      'country': 'Tchad',
    },
    {
      'text':
          'La paix ne peut être maintenue par la force; elle ne peut être obtenue que par la compréhension',
      'author': 'albert einstein',
      'category': 'Paix',
      'country': 'Allemagne',
    },
  ];

  // Navigation
  static const int homeIndex = 0;
  static const int exploreIndex = 1;
  static const int addIndex = 2;

  // Settings
  static const String themeKey = 'theme_mode';
  static const String premiumKey = 'is_premium';
  static const String notificationsKey = 'notifications_enabled';
}
