# CalorieTrack

Eine native Android-App zum Tracken von Kalorien und Makronährstoffen mit Foto-Erkennung, Spracheingabe und modernem Dark-Mode-Design.

## Features

### Kernfunktionen
- ✅ **Kalorien-Tracking** mit Tageszielen
- ✅ **Makro-Tracking** (Protein, Carbs, Fette)
- ✅ **Foto-Erkennung** von Mahlzeiten (KI-gestützt)
- ✅ **Spracheingabe** für schnelle Erfassung
- ✅ **Manuelle Eingabe** mit Lebensmittel-Suche
- ✅ **Gewichts-Tracking** mit Verlaufsdiagramm
- ✅ **Wasser-Tracking** (Gläser-Zähler)
- ✅ **Sport-Tracking** mit Kalorienberechnung

### Design & UX
- 🎨 **5 wählbare Themes** (Emerald, Ocean, Sunset, Berry, Mono)
- 🌙 **Modernes Dark-Mode-Design**
- 📱 **Swipe-Navigation** zwischen Screens
- 🎮 **Gamification** (Streaks, Badges)
- 📊 **Visualisierungen** (Charts, Fortschrittsbalken)

### Daten & Export
- 💾 **100% Offline** - Lokale SQLite-Datenbank
- 📤 **Excel-Export** für alle Daten
- 💿 **Backup & Restore** für Handy-Wechsel
- 🔒 **Datenschutz** - Keine Cloud-Pflicht

## Technologie-Stack

| Komponente | Technologie |
|------------|-------------|
| Framework | Flutter 3.x |
| Sprache | Dart |
| State Management | Riverpod |
| Datenbank | SQLite (drift) |
| Lokale KI | TensorFlow Lite |
| Charts | fl_chart |
| Excel-Export | excel |

## Projektstruktur

```
lib/
├── core/              # Kern-Funktionalitäten
│   ├── constants/     # Farben, Strings
│   ├── utils/         # BMI, Kalorien-Berechnungen
│   └── theme/         # Theme-Konfiguration
├── data/              # Daten-Schicht
│   ├── database/      # SQLite-Tabellen
│   ├── models/        # Daten-Modelle
│   └── repositories/  # Repository Pattern
├── domain/            # Geschäftslogik
│   ├── entities/      # Domain-Objekte
│   ├── usecases/      # Use Cases
│   └── services/      # ML, Speech, Notifications
├── presentation/      # UI-Schicht
│   ├── providers/     # Riverpod Providers
│   ├── screens/       # Alle Screens
│   └── widgets/       # Wiederverwendbare Widgets
└── ml/                # Machine Learning
    └── models/        # TFLite Modelle
```

## Screens

1. **Onboarding**
   - Welcome Screen
   - Persönliche Daten (Name, Geschlecht, Alter, Größe, Gewicht)
   - Zielsetzung (Abnehmen, Halten, Zunehmen)
   - Zusammenfassung mit BMI und Kalorienziel

2. **Dashboard**
   - Kreisdiagramm mit verbleibenden Kalorien
   - Makro-Übersicht (Protein, Carbs, Fette)
   - Streak-Anzeige
   - Heutige Mahlzeiten

3. **Tracking**
   - Mahlzeitentyp-Auswahl (Frühstück, Mittag, Abend, Snack)
   - Foto-Erfassung mit KI-Analyse
   - Spracheingabe
   - Manuelle Eingabe
   - Zuletzt verwendete Lebensmittel

4. **History**
   - Chronologische Liste aller Mahlzeiten
   - Filter (Tag, Woche, Alle)
   - Swipe-to-Delete
   - Tageszusammenfassungen

5. **Statistics**
   - Kalorienverlauf (Linien-Chart)
   - Makro-Verteilung (Pie-Chart)
   - Gewichtsverlauf (Area-Chart)
   - Durchschnittswerte & Trends
   - Excel-Export

6. **Profile**
   - Nutzer-Informationen
   - Streak-Statistik
   - Theme-Auswahl (5 Themes)
   - Erinnerungen
   - Backup & Restore
   - Daten-Export

## Installation

### Voraussetzungen
- Flutter SDK 3.x
- Android SDK (für Android)
- Visual Studio 2019/2022 mit C++ Desktop-Entwicklung (für Windows)
- Android Studio oder VS Code

### Setup

```bash
# Repository klonen
git clone <repo-url>
cd calorie_track

# Dependencies installieren
flutter pub get

# Code-Generierung (Drift, Riverpod)
flutter pub run build_runner build

# App starten (automatische Plattform-Erkennung)
flutter run
```

### Android Build

```bash
# Debug APK
flutter build apk

# Release APK
flutter build apk --release

# App Bundle (für Play Store)
flutter build appbundle
```

### Windows Desktop Build

```bash
# Windows-Unterstützung aktivieren (einmalig)
flutter config --enable-windows-desktop

# Debug Build
flutter build windows

# Release Build
flutter build windows --release

# Ausführbare Datei befindet sich in:
# build/windows/x64/runner/Release/calorie_track.exe
```

### Windows-App verteilen

```bash
# Release-Build erstellen
flutter build windows --release

# Alle Dateien im Ordner build/windows/x64/runner/Release/ 
# werden für die Ausführung benötigt
```

## Berechnungsformeln

### BMI
```
BMI = Gewicht(kg) / (Größe(m)²)
```

### BMR (Mifflin-St Jeor)
```
Männer: 10 × Gewicht + 6.25 × Größe - 5 × Alter + 5
Frauen: 10 × Gewicht + 6.25 × Größe - 5 × Alter - 161
```

### TDEE
```
TDEE = BMR × Aktivitätsfaktor (1.2 für sedentär)
```

### Kalorienziel für Gewichtsabnahme
```
Ziel = TDEE - 500 kcal (ca. 0.5 kg/Woche)
```

## Roadmap

### MVP (Phase 1) ✅
- [x] Onboarding-Flow
- [x] Dashboard mit Kalorien-Kreis
- [x] Manuelle Mahlzeiten-Erfassung
- [x] History & Statistiken
- [x] 5 Themes
- [x] BMI & Kalorienberechnung

### Phase 2
- [ ] Foto-Erkennung mit TFLite
- [ ] Spracheingabe-Integration
- [ ] Push-Notifications
- [ ] Wasser-Tracking
- [ ] Sport-Tracking

### Phase 3
- [ ] Cloud-Backup (optional)
- [ ] Social Features
- [ ] Rezepte & Meal-Planning
- [ ] Wearable-Integration

## Lizenz

Dieses Projekt ist für den privaten Gebrauch bestimmt.

## Autor

Roland Droll mit Unterstützung von AI-Assistenz
