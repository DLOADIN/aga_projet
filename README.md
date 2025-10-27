# Study Planner App

A comprehensive Study Planner app built with Flutter that provides task management, calendar view, reminders, and supports both local storage and Firebase cloud synchronization for cross-device access.

## 🚀 Features

- **Task Management**: Create, edit, complete, and delete tasks
- **Calendar View**: Monthly calendar with task visualization
- **Multiple Storage Options**: 
  - Local storage (SharedPreferences) for offline use
  - Firebase Cloud Firestore for real-time sync across devices
- **Authentication**: Email/password, anonymous login, or offline mode
- **Real-time Sync**: Automatic data synchronization when using Firebase
- **Data Migration**: Seamless migration from local to cloud storage

## 🔧 What Was Implemented

### Core Features
- Today screen showing tasks due today with FAB to add tasks
- Task creation form with title, description, due date, and reminder time
- Task list UI with completion toggle and delete actions
- Calendar screen with monthly grid, date selection, and task highlights
- Settings screen with authentication and storage preferences

### Firebase Integration
- **Authentication**: Email/password signup/signin and anonymous authentication
- **Cloud Firestore**: Real-time task synchronization across devices
- **Offline Support**: Works seamlessly offline with local storage fallback
- **Data Migration**: Automatic migration from local to Firebase when signing in

## 📁 Project Structure

```
lib/
  main.dart                    # App entry + authentication flow
  firebase_options.dart        # Auto-generated Firebase configuration
  models/
    task.dart                  # Task model + JSON serialization
  services/
    firebase_service.dart      # Firebase Auth & Firestore operations
    storage_service.dart       # Hybrid local/Firebase storage manager
  screens/
    auth_screen.dart           # Authentication UI (new)
    today_screen.dart          # Today's tasks + add form
    calendar_screen.dart       # Monthly calendar + date filtering
    settings_screen.dart       # Authentication & app settings
  widgets/
    task_card.dart             # Task list item UI
    task_form.dart             # Bottom sheet form to create tasks
```

## 📦 Key Dependencies

```yaml
# Core Flutter
flutter:
  sdk: flutter
cupertino_icons: ^1.0.8

# Local Storage
shared_preferences: ^2.2.2
intl: ^0.19.0

# Firebase Integration
firebase_core: ^3.6.0
firebase_auth: ^5.3.1
cloud_firestore: ^5.4.3
firebase_storage: ^12.3.2
```

## 🔥 Firebase Setup (Required for Cloud Features)

### Prerequisites
1. **Firebase Account**: Create a free account at [firebase.google.com](https://firebase.google.com)
2. **Firebase CLI**: Install globally
   ```bash
   npm install -g firebase-tools
   ```
3. **FlutterFire CLI**: Install globally
   ```bash
   dart pub global activate flutterfire_cli
   ```

### Step 1: Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Create a project" or use existing project
3. Enable Google Analytics (optional)
4. Wait for project creation

### Step 2: Enable Firebase Services
1. **Authentication**:
   - Go to Authentication → Sign-in method
   - Enable "Email/Password" and "Anonymous" providers
   
2. **Firestore Database**:
   - Go to Firestore Database → Create database
   - Start in **test mode** (or configure security rules later)
   - Choose a location near your users

### Step 3: Configure FlutterFire
1. **Login to Firebase**:
   ```bash
   firebase login
   ```

2. **Configure FlutterFire** (run in project root):
   ```bash
   flutterfire configure
   ```
   - Select your Firebase project
   - Choose platforms: android, ios, macos, web, windows
   - This generates `lib/firebase_options.dart`

### Step 4: Security Rules (Production)
For production, update Firestore security rules in Firebase Console:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can only access their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
      
      // Allow access to user's tasks subcollection
      match /tasks/{taskId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }
  }
}
```

## 🚀 How to Run

### Prerequisites
- **Flutter SDK**: Install and set up Flutter ([flutter.dev](https://flutter.dev))
- **Code Editor**: Android Studio, VS Code, or IntelliJ
- **Platform Setup**: 
  - Android: Android Studio + Android SDK
  - iOS: Xcode (macOS only)
  - Web: Chrome browser
  - Windows: Visual Studio with C++ tools

### Setup Instructions

1. **Clone the Repository**:
   ```bash
   git clone https://github.com/DLOADIN/aga_projet.git
   cd aga_project
   ```

2. **Get Dependencies**:
   ```bash
   flutter pub get
   ```

3. **Firebase Setup** (Optional but recommended):
   - Follow the [Firebase Setup](#-firebase-setup-required-for-cloud-features) section above
   - If skipped, app will work in offline mode only

4. **Run the App**:
   ```bash
   # Check available devices
   flutter devices
   
   # Run on specific platform
   flutter run -d android    # Android
   flutter run -d ios        # iOS (macOS only)
   flutter run -d chrome     # Web
   flutter run -d windows    # Windows Desktop
   ```

### Quick Start Without Firebase
The app works perfectly without Firebase setup:
1. Run `flutter pub get`
2. Run `flutter run`
3. Choose "Use Offline Mode" when the app starts
4. All data will be stored locally using SharedPreferences

## 📱 Usage Guide

### Authentication Options
When you first open the app, you'll see three options:

1. **Sign In/Sign Up**: Create account or sign in with email/password
   - Enables cross-device synchronization
   - Data backed up to Firebase Cloud Firestore
   - Real-time sync across all your devices

2. **Continue as Guest**: Anonymous authentication
   - Cloud storage without personal account
   - Data synced to Firebase but not tied to your email
   - Data may be lost if you uninstall the app

3. **Use Offline Mode**: Local storage only
   - All data stored on device using SharedPreferences
   - No internet required
   - Data not synced across devices

### Task Management
- **Add Task**: Tap the + button on Today screen
- **Complete Task**: Tap the checkbox to mark complete/incomplete
- **Delete Task**: Tap the trash icon to delete
- **View Tasks**: Use Today screen for today's tasks, Calendar for specific dates

### Data Migration
When signing in for the first time, any existing local tasks will automatically migrate to Firebase, ensuring no data loss.

## 💾 Data Storage

### Local Storage (Default)
- Tasks stored locally using SharedPreferences
- JSON serialization for task persistence
- Works completely offline
- Data stays on device only

### Firebase Cloud Storage (Optional)
- Real-time synchronization across devices
- Automatic backup and restore
- User authentication for data security
- Offline support with sync when online

## 🔧 Development & Architecture

### State Management
- Hybrid storage service supporting both local and cloud storage
- Automatic data migration from local to Firebase
- Real-time streams for UI updates
- Authentication state management

### Security
- Firebase Authentication for user management
- Firestore security rules prevent unauthorized access
- User data isolated by authentication ID
- Anonymous authentication option for privacy

## How to Run

1) Prerequisites
- Install Flutter SDK and set up an editor (Android Studio/VS Code)
- Run: `flutter doctor` and resolve any issues

2) Get dependencies
```
flutter pub get
```

3) Run on a target platform

- Android (emulator/device):
```
flutter run -d android
```

- iOS (simulator/device, macOS only):
```
flutter run -d ios
```

- Windows desktop:
```
flutter doctor --verbose
```
Ensure Visual Studio (not VS Code) with “Desktop development with C++” workload is installed, then:
```
flutter run -d windows
```

If you see “Unable to find suitable Visual Studio toolchain”, install Visual Studio Community with the C++ desktop workload and re-run `flutter doctor` until it reports no Windows toolchain issues.

## Usage Walkthrough

- Open the app → Today screen shows today’s tasks (empty state initially)
- Tap the + button → Fill in title, optional description, pick a due date and optional reminder time, save
- Toggle a task’s checkbox to mark complete; tap the trash icon to delete
- Go to Calendar → Change months with chevrons, tap a day to see tasks for that date (dots indicate days with tasks)
- Go to Settings → Toggle “Enable reminders (simulation)” to see a SnackBar; view storage method and app version

## Data Persistence

- Tasks are stored locally in SharedPreferences under a single JSON list key
- Model: `Task` includes id, title, optional description, dueDate, optional reminderTime, isCompleted, createdAt

## Known Limitations / Future Improvements

- **Enhanced Notifications**: Integrate flutter_local_notifications for real push notifications
- **Task Editing**: Add in-place task editing capabilities
- **Advanced Filtering**: Add filters for completed/pending tasks, search functionality
- **Calendar Enhancements**: Week view, recurring tasks, better month navigation
- **State Management**: Consider Provider/Riverpod/Bloc for more robust state management
- **Offline Sync**: Queue changes when offline and sync when connection restored
- **Export/Import**: Backup and restore functionality
- **Themes**: Dark mode and customizable themes
- **Tests**: Comprehensive unit and widget tests

## 🔧 Build & Release

### Android APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### iOS App (macOS only)
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```
Output: `build/web/`

## 🚨 Troubleshooting

### Common Issues

**Firebase Configuration**:
- Ensure `flutterfire configure` was run successfully
- Check that `lib/firebase_options.dart` exists
- Verify your Firebase project has Authentication and Firestore enabled

**Platform-Specific**:
- **Windows**: Install Visual Studio with C++ desktop development workload
- **Android**: Ensure Android SDK and emulator are properly set up
- **iOS**: Requires Xcode and iOS simulator (macOS only)

**General**:
- Run `flutter doctor` to check for setup issues
- Try `flutter clean && flutter pub get` for dependency issues
- Check Firebase Console for any service configuration problems

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Authors

- **DLOADIN** - *Initial work* - [GitHub Profile](https://github.com/DLOADIN)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase team for the backend services
- Contributors and testers

---

**Note**: This app demonstrates a complete Flutter application with both local and cloud storage capabilities. It's perfect for learning Flutter development, Firebase integration, and mobile app architecture patterns.
