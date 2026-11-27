# SKYDROID custom APK source overlay

This overlay contains the modified Smali source for the TESV LE 0.23.1-pre4 custom APK. The public source tree on `skydroid` is an older 0.21 base and does not include the custom launcher classes, so the overlay keeps APK changes reproducible against an Apktool decode of the current custom APK.

## Apply

1. Decode the current TESV LE APK with Apktool.
2. Run `apply-settings-overlay.ps1 -DecodedApkRoot <decoded-directory>`.
3. The script sets version code `103`, version name `0.23.1-pre4`, app label `Skydroid`, and the Internet permission required by the release checker.
4. Build, zipalign, and sign with the same TESV LE private key as previous releases.

The overlay replaces only custom launcher classes in `smali_classes2`; it does not include game files, native libraries, artwork, signing keys, or user data.

## Implemented behavior

- Keeps the established Settings page and its five main tabs, with a centered content column and centered Return Home action inside a near full-screen panel.
- Removes the duplicate Touch Controls and Performance buttons from System; these settings remain under Controls and Performance.
- Retains the grayscale white/silver-gray theme and Skyrim background.
- Changes the installed app label to `Skydroid`.
- Checks GitHub's newest release tag in the background when the home screen opens. When it differs from the installed version, a notice appears above the engine/folder status card; tapping it opens the repository Releases page.
- Preserves the SAF game-folder picker and the existing graphics, controls, performance, and driver settings.

The APK builds and verifies with the same signing certificate as pre3. The connected phone became unavailable during this build, so pre4 has not yet been installed on a device.
