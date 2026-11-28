# Skydroid custom APK source overlay

This source overlay builds Skydroid 0.23.1-pre11 from the custom TESV LE APK. Apktool rebuilds the launcher and touch overlay while retaining the existing game libraries and assets.

## Build inputs

- Apktool 2.11.1 and Android build-tools (`zipalign`, `apksigner`)
- The established TESV LE signing keystore

No Skyrim game data, generated `gen/` sources, or NDK are needed for these Android overlay changes.

## Touch HUD

- Replaces text and font-dependent symbols with packaged silver/ivory fantasy artwork for the joystick, directional pad, and action buttons.
- Uses an engraved runic joystick ring and beveled central thumb pad.
- Resolves visuals by control ID, so saved layouts keep their button positions while receiving the new artwork.
- Preserves the original `layout_v1` preference, touch hitboxes, game input mappings, multitouch, joystick behavior, visibility settings, FPS monitor, and quick-access actions.
- Scales each artwork inside its existing control bounds for the device aspect ratio.

## Launcher

- Keeps the centered Settings panel, grayscale theme, folder status, and update notice.
- Removes duplicate Touch Controls and Performance routes from System.
- App label is Skydroid and package ID is `com.tj.skyrim.tesvle`.

The APK is signed with the established TESV LE certificate and installs as an update without clearing app data.
