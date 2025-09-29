# Photo Zip Share

A Flutter app that allows users to select photos from their gallery, create a zip file, and share it using the native share intent.

## Features

- 📸 Select multiple photos from gallery
- 📦 Create zip files from selected photos
- 📤 Share zip files using native share intent (WhatsApp, Email, Drive, etc.)
- 📱 Cross-platform (Android & iOS)
- 🚀 No complex setup required

## Prerequisites

Before running this app, make sure you have:

1. **Flutter SDK** installed (version 3.0.0 or higher)
2. **Android Studio** or **Xcode** for mobile development

That's it! No complex setup required.

## Setup Instructions

### 1. Flutter Setup

If you don't have Flutter installed:

```bash
# Install Flutter (macOS)
brew install --cask flutter

# Or download from https://flutter.dev/docs/get-started/install
```

Verify installation:
```bash
flutter doctor
```

### 2. Install Dependencies

```bash
cd photo_zip_share
flutter pub get
```

### 3. Run the App

```bash
# For Android
flutter run

# For iOS
flutter run -d ios
```

That's it! The app is ready to use.

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── screens/
│   └── home_screen.dart     # Main UI screen
└── services/
    ├── photo_service.dart   # Photo selection logic
    └── zip_service.dart     # Zip creation logic
```

## Dependencies

- `image_picker`: For selecting photos from gallery
- `archive`: For creating zip files
- `path_provider`: For accessing device storage
- `share_plus`: For native share functionality
- `permission_handler`: For managing permissions

## Permissions

### Android
- `READ_EXTERNAL_STORAGE`: Access photos
- `READ_MEDIA_IMAGES`: Access media images (Android 13+)

### iOS
- `NSPhotoLibraryUsageDescription`: Access photo library
- `NSCameraUsageDescription`: Access camera (optional)

## Usage

1. **Launch the app** and grant necessary permissions
2. **Tap "Select Photos"** to choose multiple images from your gallery
3. **Tap "Create Zip & Share"** to:
   - Create a zip file from selected photos
   - Open the native share dialog
4. **Choose your preferred sharing method** (WhatsApp, Email, Google Drive, etc.)
5. **Share the zip file** with your contacts or save to cloud storage

## Troubleshooting

### Common Issues

1. **Permission Denied**
   - Make sure to grant photo library permissions
   - Check device settings for app permissions

2. **Share Dialog Not Opening**
   - Ensure the zip file was created successfully
   - Check if the file path is valid
   - Try restarting the app

3. **Build Errors**
   - Run `flutter clean && flutter pub get`
   - Check Flutter and Dart SDK versions
   - Verify all dependencies are compatible

### Debug Mode

Run in debug mode for detailed error messages:
```bash
flutter run --debug
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions:
- Check the troubleshooting section
- Create an issue on GitHub
- Review Flutter documentation

---

**Note**: This app uses the native share intent, so users can share to any app installed on their device (WhatsApp, Email, Google Drive, Dropbox, etc.) without any additional setup.
