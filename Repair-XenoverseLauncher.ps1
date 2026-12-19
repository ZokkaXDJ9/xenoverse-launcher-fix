[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter()]
    [string] $InstallDirectory = (Join-Path ([Environment]::GetFolderPath('ProgramFilesX86')) 'XenoTeam\Xenoverse')
)

$ErrorActionPreference = 'Stop'

$launcherDirectory = (Get-Item -LiteralPath $InstallDirectory).FullName
$configPath = Join-Path $launcherDirectory 'XenoverseLauncher.exe.config'
$xml = New-Object System.Xml.XmlDocument
$xml.PreserveWhitespace = $true
$xml.Load($configPath)

$settingsPath = '/configuration/userSettings/XenoverseLauncher.Properties.Settings'
$project = $xml.SelectSingleNode("$settingsPath/setting[@name='ProjectID']/value")
$token = $xml.SelectSingleNode("$settingsPath/setting[@name='AccessToken']/value")
if ($null -eq $project -or $project.InnerText.Trim() -ne '23422181' -or $null -eq $token) {
    throw "The Xenoverse public release project and AccessToken setting were not found in $configPath."
}

if ($token.InnerText -eq '') {
    Write-Output 'The launcher already uses an empty access token.'
    return
}

if ($PSCmdlet.ShouldProcess($configPath, 'Back up the configuration and clear AccessToken')) {
    $stamp = [DateTime]::UtcNow.ToString('yyyyMMddTHHmmssfffffffZ')
    $backupPath = "$configPath.$stamp.bak"
    $temporaryPath = "$configPath.$([Guid]::NewGuid().ToString('N')).tmp"

    $token.InnerText = ''
    try {
        $xml.Save($temporaryPath)
        [IO.File]::Replace($temporaryPath, $configPath, $backupPath)
    }
    finally {
        if ([IO.File]::Exists($temporaryPath)) {
            [IO.File]::Delete($temporaryPath)
        }
    }

    Write-Output "Repaired $configPath"
    Write-Output "Backup saved to $backupPath"
}
