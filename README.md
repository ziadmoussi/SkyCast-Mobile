# 🌤️ Application Météo Flutter

Application mobile Flutter moderne et professionnelle qui combine l'API OpenWeatherMap pour la météo et Google Maps pour l'affichage géographique.

## ✨ Fonctionnalités

- 🔍 **Recherche de ville** par nom
- 🌡️ **Affichage météo en temps réel** :
  - Température
  - Description (ensoleillé, nuageux, etc.)
  - Humidité
  - Vitesse du vent
- 🗺️ **Carte Google Maps** avec marqueur de localisation
- 📱 **Design moderne et épuré** avec Material Design 3
- ⚡ **Gestion des erreurs** (ville introuvable, problème réseau)
- 🔄 **Indicateur de chargement**

## 📁 Structure du Projet

```
lib/
├── main.dart                 # Point d'entrée de l'application
├── models/
│   └── weather_model.dart   # Modèle de données météo
├── services/
│   ├── api_keys.dart        # Configuration des clés API
│   └── weather_service.dart # Service pour appels API météo
├── screens/
│   ├── home_screen.dart     # Écran d'accueil (recherche)
│   ├── weather_details_screen.dart  # Écran de détails météo
│   └── map_screen.dart      # Écran avec carte Google Maps
└── widgets/
    ├── weather_card.dart    # Carte météo réutilisable
    ├── loading_indicator.dart  # Indicateur de chargement
    └── error_message.dart   # Message d'erreur
```

## 🚀 Installation

### Prérequis

- Flutter SDK (version 3.9.2 ou supérieure)
- Dart SDK
- Android Studio / Xcode (pour le développement mobile)
- Comptes API :
  - [OpenWeatherMap](https://openweathermap.org/api) (gratuit)
  - [Google Maps Platform](https://console.cloud.google.com/) (avec crédits gratuits)

### Étapes d'installation

1. **Cloner ou télécharger le projet**

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Configurer les clés API**

   #### a) Clé API OpenWeatherMap
   
   1. Allez sur [https://openweathermap.org/api](https://openweathermap.org/api)
   2. Créez un compte gratuit
   3. Générez une clé API dans votre tableau de bord
   4. Ouvrez `lib/services/api_keys.dart`
   5. Remplacez `VOTRE_CLE_OPENWEATHERMAP_ICI` par votre clé :
   ```dart
   static const String openWeatherMapKey = 'votre_cle_ici';
   ```

   #### b) Clé API Google Maps
   
   **Pour Android :**
   1. Allez sur [Google Cloud Console](https://console.cloud.google.com/)
   2. Créez un projet ou sélectionnez-en un existant
   3. Activez les APIs :
      - Maps SDK for Android
      - Maps SDK for iOS (si vous développez aussi pour iOS)
   4. Créez des identifiants (clé API)
   5. Ouvrez `android/app/src/main/AndroidManifest.xml`
   6. Remplacez `YOUR_GOOGLE_MAPS_API_KEY_HERE` par votre clé :
   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="votre_cle_ici"/>
   ```

   **Pour iOS :**
   
   **Option 1 : Via AppDelegate.swift (Recommandé)**
   1. Dans le même projet Google Cloud, créez une clé API pour iOS
   2. Installez les dépendances CocoaPods :
   ```bash
   cd ios
   pod install
   cd ..
   ```
   3. Ouvrez `ios/Runner/AppDelegate.swift` et ajoutez :
   ```swift
   import GoogleMaps
   
   // Dans la fonction application, ajoutez :
   GMSServices.provideAPIKey("votre_cle_ici")
   ```
   
   **Option 2 : Via Info.plist (Alternative)**
   Ajoutez dans `ios/Runner/Info.plist` :
   ```xml
   <key>GMSApiKey</key>
   <string>votre_cle_ici</string>
   ```
   
   4. Ouvrez aussi `lib/services/api_keys.dart` et ajoutez votre clé :
   ```dart
   static const String googleMapsKey = 'votre_cle_ici';
   ```

4. **Lancer l'application**
   ```bash
   flutter run
   ```

## 📱 Utilisation

1. **Lancez l'application**
2. **Recherchez une ville** en tapant son nom dans la barre de recherche
3. **Consultez les informations météo** affichées sur la carte
4. **Cliquez sur "Détails"** pour voir toutes les informations météo
5. **Cliquez sur "Carte"** pour voir la localisation de la ville sur Google Maps

## 🏗️ Architecture

L'application suit une architecture propre avec séparation des responsabilités :

- **Models** : Structures de données (WeatherModel)
- **Services** : Logique métier et appels API (WeatherService)
- **Screens** : Écrans de l'application
- **Widgets** : Composants UI réutilisables

## 🎨 Design

- **Material Design 3** avec thème moderne
- **Couleurs harmonieuses** : Bleu (#2196F3), blanc, gris
- **Cards avec ombres** pour un effet de profondeur
- **Icônes Material** pour une interface cohérente
- **Responsive** et optimisé pour mobile

## 📦 Dépendances

- `flutter` : SDK Flutter
- `http: ^1.2.0` : Client HTTP pour les appels API
- `google_maps_flutter: ^2.5.0` : Intégration Google Maps
- `geolocator: ^10.1.0` : Gestion de la géolocalisation

## 🐛 Résolution de problèmes

### Erreur "Clé API non configurée"
- Vérifiez que vous avez bien remplacé les clés dans `lib/services/api_keys.dart`
- Vérifiez que les clés sont valides et activées

### Erreur "Ville non trouvée"
- Vérifiez l'orthographe du nom de la ville
- Essayez avec le nom en anglais si la recherche en français ne fonctionne pas

### Carte Google Maps ne s'affiche pas
- Vérifiez que la clé API Google Maps est bien configurée dans `AndroidManifest.xml` (Android) ou `AppDelegate.swift` (iOS)
- Vérifiez que les APIs Maps SDK sont activées dans Google Cloud Console
- Vérifiez les restrictions de votre clé API (domaines, applications)

### Erreur de connexion réseau
- Vérifiez votre connexion internet
- Vérifiez que les permissions INTERNET sont bien configurées dans `AndroidManifest.xml`

## 📝 Notes pour les étudiants

Ce projet est conçu comme un exemple éducatif avec :
- Code commenté et explicatif
- Architecture claire et modulaire
- Gestion d'erreurs complète
- Bonnes pratiques Flutter

## 📄 Licence

Ce projet est un exemple éducatif. Libre d'utilisation pour l'apprentissage.

## 👨‍💻 Auteur

Projet créé pour l'apprentissage du développement Flutter.

---

**Bon développement ! 🚀**
