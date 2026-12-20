#!/usr/bin/env bash
# Builds the SFI (iOS) app for the Simulator and launches it.
# SIMULATOR may be a device name (newest iOS runtime wins) or a UDID; default: iPhone 17.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SIMULATOR="${SIMULATOR:-iPhone 17}"
DERIVED_DATA="$ROOT/build/DerivedData"

if [[ "$SIMULATOR" =~ ^[0-9A-F-]{36}$ ]]; then
  UDID="$SIMULATOR"
else
  UDID="$(xcrun simctl list devices available -j | python3 -c '
import json, sys
name = sys.argv[1]
runtimes = json.load(sys.stdin)["devices"]
ios = sorted((r for r in runtimes if ".iOS-" in r), key=lambda r: [int(p) for p in r.rsplit(".iOS-", 1)[1].split("-")])
for runtime in reversed(ios):
    for device in runtimes[runtime]:
        if device["name"] == name:
            print(device["udid"]); sys.exit()
sys.exit("no available simulator named " + name)
' "$SIMULATOR")"
fi

export DISABLE_SWIFTLINT=1
xcodebuild build \
  -project "$ROOT/sing-box.xcodeproj" \
  -scheme SFI \
  -configuration Debug \
  -destination "platform=iOS Simulator,id=$UDID" \
  -derivedDataPath "$DERIVED_DATA" \
  -skipMacroValidation -skipPackagePluginValidation \
  CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- DEVELOPMENT_TEAM= PROVISIONING_PROFILE_SPECIFIER=

APP="$DERIVED_DATA/Build/Products/Debug-iphonesimulator/sing-box.app"
BUNDLE_ID="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$APP/Info.plist")"

DEVELOPER_DIR="$(xcode-select -p)"
if [[ -d "$DEVELOPER_DIR/../Applications/DeviceHub.app" ]]; then
  open "$DEVELOPER_DIR/../Applications/DeviceHub.app"
else
  open "$DEVELOPER_DIR/Applications/Simulator.app"
fi
xcrun simctl bootstatus "$UDID" -b
xcrun simctl install "$UDID" "$APP"
xcrun simctl launch "$UDID" "$BUNDLE_ID"
