# Flutter Broadcast Demo

A Flutter application that demonstrates broadcasting and receiving messages within the application using the fbroadcast package and device battery monitoring through battery_plus.

## Features

- Custom broadcast messages system
- Real-time battery level monitoring
- Material 3 design with dark mode
- Media playback functionality (audio and video)
- File picking capabilities



## Requirements

- Flutter SDK 3.8.1 or higher
- Dart SDK 3.8.1 or higher
- Android SDK for Android deployment
- Xcode and CocoaPods for iOS deployment (macOS only)
- Visual Studio for Windows deployment

## Installation

### 1. Install Flutter

If you don't have Flutter installed, follow these steps:

1. Download the Flutter SDK from [flutter.dev](https://flutter.dev/docs/get-started/install)
2. Extract the zip file to a desired location (avoid paths with special characters or spaces)
3. Add Flutter to your PATH:

   **For Windows:**
   ```powershell
   # Add Flutter to your PATH temporarily
   $env:Path += ";C:\path\to\flutter\bin"
   
   # Or add permanently through system environment variables
   # In PowerShell (run as administrator):
   [Environment]::SetEnvironmentVariable("Path", "$env:Path;C:\path\to\flutter\bin", "Machine")
   ```

4. Verify the installation:
   ```powershell
   flutter doctor
   ```

5. Follow any additional instructions from `flutter doctor` to complete setup

### 2. Clone the Repository

```powershell
git clone https://github.com/yourusername/flutter-broadcast-demo.git
cd flutter-broadcast-demo
```

### 3. Install Dependencies

```powershell
flutter pub get
```

## Running the Project

### Run on an Emulator/Simulator

1. Start your Android emulator or iOS simulator:
   ```powershell
   flutter emulators --launch <emulator_id>
   ```

2. Run the app:
   ```powershell
   flutter run
   ```

### Run on a Physical Device

1. Connect your device via USB and enable USB debugging (for Android)
2. Verify the device is recognized:
   ```powershell
   flutter devices
   ```

3. Run the app:
   ```powershell
   flutter run
   ```

### Run for a Specific Platform

- For Android:
  ```powershell
  flutter run -d android
  ```

- For iOS:
  ```powershell
  flutter run -d ios
  ```

- For Windows:
  ```powershell
  flutter run -d windows
  ```

## Building the App

### Android APK

```powershell
flutter build apk
```
The APK file will be located at `build/app/outputs/flutter-apk/app-release.apk`

### iOS IPA (requires macOS)

```powershell
flutter build ipa
```

### Windows Application

```powershell
flutter build windows
```
The executable will be located in `build/windows/runner/Release/`

## Project Structure

- `lib/main.dart` - Entry point of the application
- `lib/src/features/` - Core features and screens of the app
- `lib/src/menu/` - Navigation and menu-related components
- `lib/src/utils/` - Utility functions and helper classes

## Dependencies

- [fbroadcast](https://pub.dev/packages/fbroadcast) - For handling broadcast events within the app
- [battery_plus](https://pub.dev/packages/battery_plus) - For accessing device battery information
- [file_picker](https://pub.dev/packages/file_picker) - For selecting files from the device
- [video_player](https://pub.dev/packages/video_player) - For video playback
- [chewie](https://pub.dev/packages/chewie) - Video player UI wrapper
- [just_audio](https://pub.dev/packages/just_audio) - For audio playback
- [rxdart](https://pub.dev/packages/rxdart) - For reactive programming
- [audio_session](https://pub.dev/packages/audio_session) - For handling audio sessions

## Troubleshooting

### Common Issues

1. **Flutter command not found**:
   - Ensure Flutter is in your PATH environment variable
   - Restart your terminal or IDE after adding Flutter to PATH

2. **Dependency Issues**:
   - Try `flutter clean` followed by `flutter pub get`

3. **Platform-Specific Issues**:
   - Android: Check your Android SDK installation and `local.properties` file
   - iOS: Ensure Xcode command-line tools are installed
   - Windows: Verify Visual Studio and Windows development workload are installed

### Getting Help

If you encounter any issues not covered here, please:
- Check the [Flutter documentation](https://flutter.dev/docs)
- Visit [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
- Open an issue in the repository

## License

*[Add your license information here]*

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request
