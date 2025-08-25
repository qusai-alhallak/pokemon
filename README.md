# Pokemon Flutter App

A Flutter application that fetches and displays Pokémon data from the [PokéAPI](https://pokeapi.co/).  
The project follows **Clean Architecture** principles with **BLoC** state management.

---

## 🚀 Features
- Browse a list of Pokémon.
- View detailed information about each Pokémon.
- Clean Architecture structure:
  - **Core** (constants, theme, networking, error handling)
  - **Data** (models, data sources, repositories)
  - **Domain** (entities, use cases, repository interfaces)
  - **Presentation** (UI pages, widgets, BLoCs)

---

## 📂 Project Structure
```
lib/
│── core/                # Constants, theme, network client, error handling
│── data/                # Data sources, models, repository implementations
│── domain/              # Entities, use cases, abstract repositories
│── presentation/        # UI pages, widgets, and BLoCs
│── main.dart            # App entry point
```

---

## 🛠️ Setup Instructions

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (latest stable version recommended)
- [Dart SDK](https://dart.dev/get-dart) (comes with Flutter)
- Android Studio / VS Code with Flutter extensions
- Device/emulator setup (Android or iOS)

### Steps
1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/pokemon-flutter-app.git
   cd pokemon-flutter-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

---

## 📦 Dependencies
This project uses:
- `flutter_bloc` → State management
- `http` → API calls
- `equatable` → Value equality for entities and states

(See `pubspec.yaml` for the full list.)

---

