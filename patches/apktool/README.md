# SKYDROID APK overlay: touch routing

This source overlay updates the custom `ApprovedLauncherView$ReferenceSurface`
class used by the already-redesigned TESV-LE APK. The public `skydroid` source
branch does not contain that APK-only launcher class, so this file is retained
as the reproducible smali source for the current APK build rather than being
presented as a Java source change to the unrelated original launcher screen.

## Apply

In an Apktool-decoded copy of the current TESV-LE APK, replace:

`smali_classes2/com/tj/skyrim/ApprovedLauncherView$ReferenceSurface.smali`

with the matching file from this directory, then rebuild with Apktool, align,
and sign using the same private key as the installed APK. This patch's signing
key is not included.

## Changes

- Touch input activates only the four visible menu focus bands within the
  right-hand navigation panel. Empty space, separators, and other screen areas
  are inert.
- PLAY, MODS, and SETTINGS invoke the existing play, Mod Manager, and setup
  actions directly from touch or gamepad selection.
- CREDITS keeps its existing direct action.

The accompanying request text ends mid-sentence in the CONTROLS/TOUCH section;
this overlay implements only requirements fully present in that supplied text.
