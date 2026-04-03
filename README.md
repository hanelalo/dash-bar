<div align="center">
  <img src="DashBar.iconset/icon_256x256.png" alt="DashBar Logo" width="128" height="128">
  <h1>DashBar</h1>
  <p>A minimalist, ultra-lightweight macOS menu bar manager.</p>
</div>

## 🌟 Introduction

Do you have a MacBook with a notch and too many menu bar icons? **DashBar** is here to help! 

DashBar is a tiny, native macOS utility written in Swift that lets you hide menu bar items to give your Mac a cleaner look. It works by using a clever "visual trick" (a resizable, invisible separator) to natively hide and show icons without requesting sensitive Accessibility or Screen Recording permissions.

## ✨ Features

- **Zero Permissions**: No need to grant Accessibility or Screen Recording permissions.
- **Ultra Lightweight**: Pure Swift and AppKit/SwiftUI. Uses virtually zero CPU and Memory.
- **Auto-Hide**: Automatically collapses your icons after a configurable delay.
- **Invisible Separator**: The divider is completely transparent and takes up just 1 pixel of space when collapsed, ensuring a perfectly clean menu bar.
- **Launch at Login**: Native support for macOS 13+ `SMAppService` auto-start.

## 🚀 How to Use

1. Launch DashBar. You will see a new chevron icon (`<`) in your menu bar.
2. Hold down the **`Command (⌘)`** key on your keyboard.
3. Drag the icons you want to hide to the **left** of the `<` icon.
4. Click the `<` icon to collapse them, and click `>` to expand them.
5. **Right-click** (or `Control + Click`) the `<` or `>` icon to open Preferences or Quit the app.

## 🛠 Building from Source

You don't need a heavy Xcode project to build DashBar. You can compile and package it directly from the terminal.

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/dash-bar.git
   cd dash-bar
   ```

2. Compile the app:
   ```bash
   ./build.sh
   ```
   This will create a `DashBar.app` bundle in the current directory.

3. (Optional) Create a distributable DMG file:
   ```bash
   ./create_dmg.sh
   ```

*(Note: Pre-built binaries are not signed. You may need to Right-Click -> Open the `.app` or `.dmg` for the first time to bypass macOS Gatekeeper.)*

## 📝 Configuration Scripts

The project includes several helper scripts for developers:
- `build.sh`: Compiles Swift source code into a macOS `.app` bundle.
- `create_dmg.sh`: Packages the `.app` into a classic `.dmg` disk image.
- `generate_icns.sh`: Converts `DashBar.iconset` PNGs into an Apple `AppIcon.icns` file.
- `round_corners.sh`: A utility script using ImageMagick to crop square images into transparent macOS squircles.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
