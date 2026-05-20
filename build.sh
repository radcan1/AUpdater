#!/bin/bash
# Builds MacUpdater.app and places it on the Desktop.
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_NAME="MacUpdater"
APP_BUNDLE="$HOME/Desktop/$APP_NAME.app"
BINARY_DIR="$APP_BUNDLE/Contents/MacOS"

echo "Building Mac Updater..."
echo "This takes about 30-60 seconds on first build."
echo ""

# Clean previous build
rm -rf "$APP_BUNDLE"
mkdir -p "$BINARY_DIR"

# Compile all Swift source files
swiftc \
  -framework Cocoa \
  -framework SwiftUI \
  -O \
  "$SCRIPT_DIR/Sources/main.swift" \
  "$SCRIPT_DIR/Sources/CommandRunner.swift" \
  "$SCRIPT_DIR/Sources/SizeFetcher.swift" \
  "$SCRIPT_DIR/Sources/ReleaseNotesFetcher.swift" \
  "$SCRIPT_DIR/Sources/SkipList.swift" \
  "$SCRIPT_DIR/Sources/Sudo.swift" \
  "$SCRIPT_DIR/Sources/UpdateEngine.swift" \
  "$SCRIPT_DIR/Sources/InstallEngine.swift" \
  "$SCRIPT_DIR/Sources/MaintenanceEngine.swift" \
  "$SCRIPT_DIR/Sources/ContentView.swift" \
  "$SCRIPT_DIR/Sources/InstallView.swift" \
  "$SCRIPT_DIR/Sources/MaintenanceView.swift" \
  "$SCRIPT_DIR/Sources/UpdateLogSheet.swift" \
  "$SCRIPT_DIR/Sources/SkippedAppsSheet.swift" \
  "$SCRIPT_DIR/Sources/ReleaseNotesSheet.swift" \
  -o "$BINARY_DIR/$APP_NAME"

# Write Info.plist
cat > "$APP_BUNDLE/Contents/Info.plist" << 'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key>
    <string>MacUpdater</string>
    <key>CFBundleDisplayName</key>
    <string>Mac Updater</string>
    <key>CFBundleIdentifier</key>
    <string>com.user.MacUpdater</string>
    <key>CFBundleVersion</key>
    <string>1.0</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    <key>CFBundleExecutable</key>
    <string>MacUpdater</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>NSHighResolutionCapable</key>
    <true/>
    <key>LSMinimumSystemVersion</key>
    <string>13.0</string>
    <key>NSPrincipalClass</key>
    <string>NSApplication</string>
    <key>NSAppleScriptEnabled</key>
    <true/>
</dict>
</plist>
PLIST

# Ad-hoc code sign so macOS doesn't block it
codesign --sign - --force --deep "$APP_BUNDLE" 2>/dev/null || true

echo ""
echo "Build complete."
echo ""
echo "App saved to your Desktop: $APP_BUNDLE"
echo ""
echo "Opening now..."
echo ""
echo "NOTE: If macOS says it cannot be opened because the developer cannot be verified,"
echo "right-click the app icon and choose Open, then click Open in the dialog."
echo ""

open "$APP_BUNDLE"
