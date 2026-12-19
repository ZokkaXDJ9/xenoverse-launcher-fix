# Xenoverse Launcher Fix

The Windows launcher for *Xenoverse: Per Aspera Ad Astra* can show an internet connection error and hide the download button when GitLab rejects its bundled access token. The game's GitLab project lists releases publicly. The repair clears `AccessToken` in `XenoverseLauncher.exe.config` so the installed launcher can read that list again.

## Apply the repair

1. Close the Xenoverse launcher.
2. Open PowerShell as administrator if Xenoverse is installed under `Program Files (x86)`.
3. From this repository's directory, run the script.

   ```powershell
   .\Repair-XenoverseLauncher.ps1
   ```

   For a custom installation, pass `-InstallDirectory 'D:\Games\Xenoverse'`. Add `-WhatIf` to preview the change.

4. Open Xenoverse from its usual shortcut. Click **Download** if the game is missing. Once it is installed, click **Play**.

The script prints the location of the dated `.bak` file it creates beside the launcher configuration. To undo the change, close the launcher and copy that backup over `XenoverseLauncher.exe.config`.

[Public GitLab releases](https://gitlab.com/xenorepo/Xenoverse-public/-/releases)
