// API Configuration
// Using OpenWeatherMap free tier
const String kWeatherApiBaseUrl = 'https://api.openweathermap.org/data/2.5';
const String kWeatherApiKey = '366f326e22c7c17c223e5d167c62aee9';

// Default city if location unavailable
const String kDefaultCity = 'Tashkent';
const double kDefaultLat = 41.2995;
const double kDefaultLon = 69.2401;

// Uzbekistan regions (viloyatlar)
const List<Map<String, dynamic>> kUzbekistanRegions = [
  {'name': 'Toshkent shahri', 'lat': 41.2995, 'lon': 69.2401},
  {'name': 'Toshkent viloyati', 'lat': 41.1100, 'lon': 69.2797},
  {'name': 'Samarqand', 'lat': 39.6542, 'lon': 66.9597},
  {'name': 'Buxoro', 'lat': 39.7680, 'lon': 64.4219},
  {'name': 'Namangan', 'lat': 41.0011, 'lon': 71.6725},
  {'name': 'Andijon', 'lat': 40.7821, 'lon': 72.3442},
  {'name': 'Farg\'ona', 'lat': 40.3864, 'lon': 71.7864},
  {'name': 'Qashqadaryo', 'lat': 38.8610, 'lon': 65.7908},
  {'name': 'Surxondaryo', 'lat': 37.9400, 'lon': 67.5700},
  {'name': 'Jizzax', 'lat': 40.1158, 'lon': 67.8422},
  {'name': 'Sirdaryo', 'lat': 40.8339, 'lon': 68.6628},
  {'name': 'Xorazm', 'lat': 41.5533, 'lon': 60.6233},
  {'name': 'Navoiy', 'lat': 40.1033, 'lon': 65.3794},
  {'name': 'Qoraqalpog\'iston', 'lat': 43.7811, 'lon': 59.0119},
];
