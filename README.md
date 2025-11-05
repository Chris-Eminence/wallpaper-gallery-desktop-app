# Wallpaper Gallery Desktop App

A cross-platform **desktop** wallpaper gallery built with **Flutter**. Browse, preview, and manage high-quality wallpapers with a clean, responsive desktop UI. This project targets Windows, macOS, and Linux using Flutter's multi-platform support.

---

## Video Demo Link:
https://drive.google.com/file/d/1-ADlYnEnycd_dQCRiL2BsDEowfDUcp_9/view?usp=sharing

## .EXE folder link
https://drive.google.com/drive/folders/1eJB_jJdywl5McuYcBLl5-lT-kzPwGaEU?usp=sharing

### Prerequisites
- Flutter (recommended `>= 3.0`)
- Desktop support enabled for your OS:
```
flutter config --enable-windows-desktop
flutter config --enable-macos-desktop
flutter config --enable-linux-desktop
```
### Clone & Run
```
git clone https://github.com/Chris-Eminence/wallpaper-gallery-desktop-app.git
cd wallpaper-gallery-desktop-app
flutter pub get
flutter run -d windows   # or -d macos / -d linux
```

### Build Release
```
flutter build windows --release
```

### Project Layout
```
/android
/ios
/web
/windows
/macos
/linux
/lib        # Dart source code (main app code)
/assets     # images & icons used by the app
/pubspec.yaml
/README.md
```

### Features
-  Responsive grid/gallery of wallpapers
-  Desktop-friendly UI (window resizing, menus)
-  Multi-platform support (Windows / macOS / Linux)


### Development Notes & Tips

-  Use Flutter hot reload for fast iteration while developing UI.
-  Keep assets organized under /assets and referenced in pubspec.yaml.
-  If you add native wallpaper-setting features, add platform-specific implementations under /windows, /macos, and /linux.
