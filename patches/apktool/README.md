# SKYDROID custom APK source overlay

This overlay contains the modified Smali source for the current TESV LE 0.23.1-pre3 custom APK. The public source tree on `skydroid` is an older 0.21 base and does not include the custom launcher classes, so the overlay keeps the APK changes reproducible against an Apktool decode of the current custom APK.

## Apply

1. Decode the current TESV LE APK with Apktool.
2. Run `apply-settings-overlay.ps1 -DecodedApkRoot <decoded-directory>`.
3. The script sets metadata to version code `102` and name `0.23.1-pre3`.
4. Build, zipalign, and sign with the same TESV LE private key as the previous release.

The overlay replaces only custom launcher classes in `smali_classes2`; it does not include game files, native libraries, artwork, signing keys, or user data.

## Implemented behavior

- Adds Skyrim journal-style Settings tabs for Graphics, Controls, Performance, Drivers, and System while reusing the launcher's existing backed settings views.
- Splits Controls into Gamepad and Touch groups. The supported Nintendo layout toggle (A/B and X/Y swap) remains functional and stored by the existing system.
- Leaves arbitrary physical-button remapping explicitly unavailable because the native input layer does not expose configurable per-button assignments.
- Reuses the existing graphics INI/preferences, performance controls, driver detection/selection, SAF game-folder picker and persistent URI grant.
- Adds gamepad focus navigation for Settings controls, A activation, RB/RT tab cycling, and a circular five-tab order.
- Retains the previous fix that makes empty menu areas inert and routes PLAY, MODS, and SETTINGS to their existing functions.

## Startup crash fix and verification

Pre-release 2 crashed before drawing the launcher because ART rejected `ApprovedLauncherView.createPage()` with a `VerifyError` (register `v13` had conflicting types across menu branches). The affected menu comparisons now use stable temporary registers. Pre-release 3 was rebuilt, signature-verified, installed over pre-release 2, launched on the connected Android phone, and visually confirmed rendering the settings interface without a fatal exception.
