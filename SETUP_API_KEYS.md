# 🔑 Guide de Configuration des Clés API

Ce guide détaille étape par étape comment configurer les clés API nécessaires pour faire fonctionner l'application.

## 📋 Prérequis

Avant de commencer, vous devez avoir :
- Un compte Google (pour Google Maps)
- Un compte OpenWeatherMap (gratuit)

---

## 🌤️ 1. Configuration de la Clé API OpenWeatherMap

### Étape 1 : Créer un compte
1. Allez sur [https://openweathermap.org/api](https://openweathermap.org/api)
2. Cliquez sur **"Sign Up"** (Inscription)
3. Remplissez le formulaire (gratuit)
4. Vérifiez votre email

### Étape 2 : Obtenir la clé API
1. Connectez-vous à votre compte
2. Allez dans **"API keys"** dans le menu
3. Vous verrez une clé par défaut (ou créez-en une nouvelle)
4. **Copiez cette clé**

### Étape 3 : Configurer dans le projet
1. Ouvrez le fichier `lib/services/api_keys.dart`
2. Remplacez `VOTRE_CLE_OPENWEATHERMAP_ICI` par votre clé :
```dart
static const String openWeatherMapKey = 'votre_cle_ici_1234567890abcdef';
```

✅ **C'est tout !** L'API OpenWeatherMap est maintenant configurée.

---

## 🗺️ 2. Configuration de la Clé API Google Maps

### Étape 1 : Créer un projet Google Cloud
1. Allez sur [Google Cloud Console](https://console.cloud.google.com/)
2. Connectez-vous avec votre compte Google
3. Cliquez sur **"Sélectionner un projet"** puis **"NOUVEAU PROJET"**
4. Donnez un nom à votre projet (ex: "Flutter Weather App")
5. Cliquez sur **"CRÉER"**

### Étape 2 : Activer les APIs nécessaires
1. Dans le menu latéral, allez dans **"APIs & Services"** > **"Bibliothèque"**
2. Recherchez et activez :
   - **"Maps SDK for Android"** (pour Android)
   - **"Maps SDK for iOS"** (pour iOS, si vous développez pour iOS)
3. Cliquez sur **"ACTIVER"** pour chaque API

### Étape 3 : Créer les clés API

#### Pour Android :
1. Allez dans **"APIs & Services"** > **"Identifiants"**
2. Cliquez sur **"CRÉER DES IDENTIFIANTS"** > **"Clé API"**
3. Donnez un nom (ex: "Android Maps Key")
4. **Copiez la clé générée** (vous ne pourrez plus la voir après)
5. (Optionnel) Cliquez sur **"RESTREINDRE LA CLÉ"** pour la sécurité :
   - Restrictions d'application : **Applications Android**
   - Ajoutez le nom du package : `com.example.prjt_fnl` (vérifiez dans `android/app/build.gradle`)
   - Restrictions d'API : **Maps SDK for Android**

#### Pour iOS :
1. Créez une nouvelle clé API (ou réutilisez celle d'Android)
2. Donnez un nom (ex: "iOS Maps Key")
3. **Copiez la clé générée**
4. (Optionnel) Restreignez la clé :
   - Restrictions d'application : **Applications iOS**
   - Ajoutez l'ID de bundle : `com.example.prjtFnl` (vérifiez dans `ios/Runner.xcodeproj`)

### Étape 4 : Configurer dans le projet

#### Pour Android :
1. Ouvrez `android/app/src/main/AndroidManifest.xml`
2. Trouvez la section `<meta-data>` avec `com.google.android.geo.API_KEY`
3. Remplacez `YOUR_GOOGLE_MAPS_API_KEY_HERE` par votre clé :
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="votre_cle_android_ici"/>
```

#### Pour iOS :
**Option A : Via AppDelegate.swift (Recommandé)**
1. Installez les dépendances CocoaPods :
```bash
cd ios
pod install
cd ..
```
2. Ouvrez `ios/Runner/AppDelegate.swift`
3. Ajoutez l'import et la configuration :
```swift
import Flutter
import UIKit
import GoogleMaps  // Ajoutez cette ligne

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Ajoutez cette ligne avec votre clé API
    GMSServices.provideAPIKey("votre_cle_ios_ici")
    
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

**Option B : Via Info.plist (Alternative)**
1. Ouvrez `ios/Runner/Info.plist`
2. Ajoutez avant la balise `</dict>` :
```xml
<key>GMSApiKey</key>
<string>votre_cle_ios_ici</string>
```

#### Configuration dans le code Dart :
1. Ouvrez `lib/services/api_keys.dart`
2. Remplacez `VOTRE_CLE_GOOGLE_MAPS_ICI` par votre clé :
```dart
static const String googleMapsKey = 'votre_cle_ici';
```

---

## ✅ Vérification

Pour vérifier que tout est bien configuré :

1. **Vérifiez les clés API** :
   - Ouvrez `lib/services/api_keys.dart`
   - Les deux clés ne doivent plus contenir les valeurs par défaut

2. **Testez l'application** :
   ```bash
   flutter run
   ```

3. **Testez la recherche météo** :
   - Recherchez une ville (ex: "Paris")
   - Vous devriez voir les données météo s'afficher

4. **Testez la carte** :
   - Cliquez sur le bouton "Carte"
   - La carte Google Maps devrait s'afficher avec un marqueur

---

## 🐛 Problèmes Courants

### Erreur "Clé API invalide" (OpenWeatherMap)
- Vérifiez que vous avez bien copié toute la clé
- Vérifiez que votre compte OpenWeatherMap est actif
- Attendez quelques minutes après la création de la clé (activation peut prendre du temps)

### Carte Google Maps ne s'affiche pas (Android)
- Vérifiez que la clé est bien dans `AndroidManifest.xml`
- Vérifiez que l'API "Maps SDK for Android" est activée
- Vérifiez les restrictions de la clé API (elles doivent correspondre à votre app)

### Carte Google Maps ne s'affiche pas (iOS)
- Vérifiez que vous avez fait `pod install` dans le dossier `ios`
- Vérifiez que la clé est bien dans `AppDelegate.swift` ou `Info.plist`
- Vérifiez que l'API "Maps SDK for iOS" est activée
- Vérifiez les restrictions de la clé API

### Erreur de compilation iOS
- Assurez-vous d'avoir Xcode installé
- Exécutez `cd ios && pod install && cd ..`
- Nettoyez le projet : `flutter clean && flutter pub get`

---

## 🔒 Sécurité

⚠️ **Important** : Ne commitez jamais vos clés API dans un dépôt public !

- Ajoutez `lib/services/api_keys.dart` dans `.gitignore` si vous partagez le code
- Utilisez des variables d'environnement pour la production
- Restreignez vos clés API dans Google Cloud Console

---

## 📚 Ressources

- [Documentation OpenWeatherMap](https://openweathermap.org/api)
- [Documentation Google Maps Platform](https://developers.google.com/maps/documentation)
- [Flutter Google Maps Plugin](https://pub.dev/packages/google_maps_flutter)

---

**Besoin d'aide ?** Consultez le README.md principal ou créez une issue sur le dépôt du projet.

