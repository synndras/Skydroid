# TESV LE 0.23.1-pre3

- Fixes the startup crash in pre2: Android ART rejected `ApprovedLauncherView.createPage()` with a `VerifyError` due to a register holding incompatible types across menu branches.
- Uses stable temporary registers for the affected menu comparisons.
- Built and signed with the existing TESV LE certificate.
- Installed over pre2 and launched on the connected Android phone. The launcher remained running and rendered the settings screen; no fatal exception was logged.
