# Copies my Windows dotfiles into place.
# Anything it replaces is copied to <name>.bak first.
$ErrorActionPreference = "Stop"

$tmp = Join-Path $env:TEMP "windows-dotfiles-install"
$zip = Join-Path $tmp "main.zip"
if (Test-Path $tmp) {
    Remove-Item $tmp -Recurse -Force
}
New-Item -ItemType Directory -Path $tmp | Out-Null

Invoke-WebRequest -Uri "https://github.com/aldrsze/windows-dotfiles/archive/refs/heads/main.zip" -OutFile $zip
Expand-Archive -Path $zip -DestinationPath $tmp -Force
$repo = Join-Path $tmp "windows-dotfiles-main"

function Install-Item {
    param([string]$Source, [string]$Target)

    if (Test-Path $Target) {
        Copy-Item $Target "$Target.bak" -Recurse -Force
        Write-Host "backed up $Target -> $Target.bak"
    }

    $parent = Split-Path -Parent $Target
    if (-not (Test-Path $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    Copy-Item $Source $Target -Recurse -Force
    Write-Host "installed $Target"
}

$terminalLocalState = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState"

Install-Item "$repo\windows-terminal\settings.json" "$terminalLocalState\settings.json"
Install-Item "$repo\powershell\pwsh\Microsoft.PowerShell_profile.ps1" "$env:USERPROFILE\Documents\PowerShell\Microsoft.PowerShell_profile.ps1"
Install-Item "$repo\powershell\windows-powershell\Microsoft.PowerShell_profile.ps1" "$env:USERPROFILE\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
Install-Item "$repo\ohmyposh\arch.omp.json" "$env:USERPROFILE\.config\ohmyposh\arch.omp.json"
Install-Item "$repo\vscodium\user\settings.json" "$env:APPDATA\VSCodium\User\settings.json"
Remove-Item $tmp -Recurse -Force
