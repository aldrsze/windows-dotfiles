# Copies my Windows dotfiles into place.
# Anything it replaces is copied to <name>.bak first.
$ErrorActionPreference = "Stop"

$scripts = Split-Path -Parent $MyInvocation.MyCommand.Path
$repo = Split-Path -Parent $scripts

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
Read-Host "Press Enter to close"
